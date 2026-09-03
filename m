From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system.autoUpgrade relies on deprecated functionality for flakes
Date: Thu, 03 Sep 2026 08:14:29 +0000
Message-ID: <349734.c5522695291@nixpkgs.nixlore.dev>
In-Reply-To: <349734@nixpkgs.nixlore.dev>
References: <349734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349734#issuecomment-5522695291
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Zocker1999NET I think this bit `upgrade = false; # honor flake.lock` breaks it for me


The `upgrade` option currently does not affect flake setups. Thats a misconception I had at the time of writing that config & comment. If you look into the module, you will see that the upgrade option does add the --upgrade flag to nixos-rebuild. But the manual of nixos-rebuild clearly specifies that this flag does not change anything for flake setups, because it was only meant to upgrade the nix-channels, which are not used by flakes.

You're right, in my case I update the flake.lock out of band (manually for now).

But you can try out whether adding --update-inputs to the args option does the trick for you. It should definitely work for local flakes stored in /etc/nixos/flake.nix. But I do not know if that nixos-rebuild option also works for Github flakes. Please report whether that works, if so I would add to an upcoming PR of mine that the upgrade option also starts to work for flake setups.

If that does not work, then for now you would need a CI or manually updating the flake.lock for the system to actually use newer packages.
