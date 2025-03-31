From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild build-image` does not list available image variant if grub is disabled
Date: Mon, 31 Mar 2025 11:31:07 +0000
Message-ID: <394626.c2765950972@nixpkgs.nixlore.dev>
In-Reply-To: <394626@nixpkgs.nixlore.dev>
References: <394626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394626#issuecomment-2765950972
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should be because build-image does not treat the set of image variants as lazy attribute set, but evaluating all of those derivations eagerly. This is not required to list available variants.

But I think it is to get the file name of the image?  The whole thing boils down to `nix-instantiate --eval --strict --json --expr "with import <nixpkgs/nixos> {}; builtins.mapAttrs (n: v: v.passthru.filePath) config.system.build.images"`. I don't think we can get `v.passthru.filePath` here without evaluating `v`, but maybe I am missing something?

I believe getting the whole image name on stdout in the end is quite useful for scripting & automation purposes, so I'd like to keep that. We could of course eval config.system.build.images twice. Once just for the names/variants and a second time a bit later just for the image filename. That might actually be a good compromise? What do you think @Aleksanaa?

---

That being said, my plan would be to increase the priority of things like filesystems and bootloaders defined in the images to something higher than the default, but still a bit lower than mkForce. That way you could i.e. use bootloader A for your host by default, but still be able to build a working image for a platform requiring bootloader B.
If bootloader B turns out not to be necessary for the platform to work (no idea about linode here) it shouldn't be in the image config in the first place.
