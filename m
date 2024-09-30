From: "Electrostasy" <Electrostasy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Towards unified image builders
Date: Mon, 30 Sep 2024 16:45:42 +0000
Message-ID: <324817.c2383693430@nixpkgs.nixlore.dev>
In-Reply-To: <324817@nixpkgs.nixlore.dev>
References: <324817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324817#issuecomment-2383693430
X-GitHub-Login: Electrostasy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use `repart` for generating flashable images for SBCs, such as Raspberry Pi, instead of the `sdImage` builder, so I would like to share my thoughts on this usecase. I noticed some inherent shortcomings in `repart` images from `systemd-repart`:
- No MBR/hybrid MBR support means we can't use `repart` generated images on older SBCs that do not support booting from GPT, like the Raspberry Pi 02w and 3B+, without [additional post-processing](https://github.com/Electrostasy/dots/blob/978d1fb0e8e64bc10ac1e21f154682837a66e4b0/hosts/deimos/image.nix#L84-L91). As far as I can tell it's on the [TODO](https://github.com/systemd/systemd/blob/26e6986527fe553edf35a442a520deb10c45a155/TODO#L2421-L2426).
- No way to configure the size of the GPT (or create holes in it, for e.g. between the header and actual table) to accommodate SOCs expecting u-boot at a specific offset:
  - One such SOC is the RK3588, which expects u-boot to be present at offset 0x00008000 (sector 64 at 512 sector size), but with `repart`, best we can do is 0x00100000 (sector 2048 at 512 sector size), so the `repart` image is not bootable.
  - There is [holey](https://github.com/samueldr/holey), which looks promising, but from what I can tell, it cannot modify an existing GPT.

On my second point, just brainstorming here, but could we use `systemd-repart`/`repart`/something based on them to *add* partitions to an image file with a pre-existing GPT? I can see that adding partitions is supported in `systemd-repart`, at least, but this looks like it could get complicated.

In general, on SBCs that support booting from GPT, like the Raspberry Pi 4 and [Compute Module 4](https://github.com/Electrostasy/dots/blob/978d1fb0e8e64bc10ac1e21f154682837a66e4b0/hosts/luna/image.nix), `repart` works very well. I find the overall interface of the `repart` module to be very nice to use, and while there are some limitations inherent with `systemd-repart` that cannot fully replace `sdImage` for me yet, having pre-/post-process options could work around some SBC-specific requirements.
