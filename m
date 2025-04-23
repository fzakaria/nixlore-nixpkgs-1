From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/repart-image: init interactive
Date: Wed, 23 Apr 2025 10:49:11 +0000
Message-ID: <351699.r2786733048@nixpkgs.nixlore.dev>
In-Reply-To: <351699@nixpkgs.nixlore.dev>
References: <351699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351699#pullrequestreview-2786733048
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank your for doing this!

Something similar was on my list since I worked on `nixos-rebuild build-image` but this is much better than what I could come up with for a start.

We could add this to the pre-defined list in `image/images.nix`. We would have to set the options in `image/file-options.nix` and set `system.build.image`.
This would allow users to run `nixos-rebuild build-image --image-variant repart-interactive`.
(new in 25.05; i am still working on documentation for this, i.e. https://github.com/NixOS/nixpkgs/blob/58913b195545731e58e361e2e08d6932d5d969af/nixos/doc/manual/installation/building-images-via-nixos-rebuild-build-image.chapter.md)

---

Regarding future work: I believe both,

* legacy boot could be done while still not requiring a vm to build by using limine instead of grub for that, as you can just install into an image.
* zfs could be done by leaving the basic partitioning and the esp to repart and doing zpools and datasets after that.

There will most likely still be a long-tail of setups this doesn't cover (i.e. zfs-native bootloaders, grub2 and mdraid, maybe btrfs? etc)

But I am willing to work on this if it means we can replace many uses of `make-disk-image.nix` with a more flexible, declarative alternative with systemd-repart.

Another thing I haven't yet been able to think enough about is how some of this could work with disko. Even though it's out of tree and we don't need to _support_ it, i think it's popular enough to think about whether is feasible to find an interface where hardware/provider-specific image options could be easisly combined with a choice of either disko config or repart config for ~(bootloader, partitioning, fileSystems, maybe compression/signining/metadata).

Hope that made sense, thanks for reading!
