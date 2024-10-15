From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenVPN3 oauth2: failed to disconnect tunnel
Date: Tue, 15 Oct 2024 18:20:11 +0000
Message-ID: <348274.c2414711577@nixpkgs.nixlore.dev>
In-Reply-To: <348274@nixpkgs.nixlore.dev>
References: <348274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348274#issuecomment-2414711577
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you think this could be fixed soon

I'm not sure. I try to help out with reviewing it, but we still need someone with a commit access to merge the PR.

> or do you have suggestions on how to run this .ovpn file through my host?

Hmm. You could patch your copy of Nixpkgs to include the PR changes, but it's a little tough. There are several options how to do it:

1. Overlays aren't a great idea in this case, because there are several pretty big changes made.
2. If you run Flakes, you could make a local `git clone` of Nixpkgs, `git switch` to the branch you prefer, and `git cherry-pick` the PR commits; you would then change the Nixpkgs input in your Flake to point to this local copy. It is terribly inconvenient to update, though.
3. Use IFD to patch Nixpkgs. This is an advanced and not well-documented technique, so I advice you to ask for help in Matrix space if you run into issues, but the basic idea is that you can use `patchedNixpkgs = (import inputs.nixpkgs { system = "x86_64-linux"; }).applyPatches { .. };` and then `import "${patchedNixpkgs}/nixos/lib/eval-config.nix" { .. };` to build a `nixosSystem` that works for flakes. My personal config this trick with some conveniences on top ([one](https://github.com/KFearsoff/NixOS-config/blob/740ce753d8fa67dde60cc83494bee67f90468526/flake.nix#L124-L135), [two](https://github.com/KFearsoff/NixOS-config/blob/740ce753d8fa67dde60cc83494bee67f90468526/lib/builders.nix))

Hope that helps, at least a little!
