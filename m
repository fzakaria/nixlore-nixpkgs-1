From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfsUnstable: 2.2.3-unstable-2024-02-12 -> 2.2.3
Date: Mon, 26 Feb 2024 03:22:12 +0000
Message-ID: <291402.rc1502003652@nixpkgs.nixlore.dev>
In-Reply-To: <291402.rc1501993460@nixpkgs.nixlore.dev>
References: <291402@nixpkgs.nixlore.dev> <291402.rc1501993460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291402#discussion_r1502003652
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/unstable.nix b/pkgs/os-specific/linux/zfs/unstable.nix
> @@ -17,7 +17,7 @@ callPackage ./generic.nix args {
>    # check the release notes for compatible kernels
>    kernelCompatible =
>      if stdenv'.isx86_64 || removeLinuxDRM
> -    then kernel.kernelOlder "6.9"
> +    then kernel.kernelOlder "6.8"

One of the problems tho is that folks are motivated to use zfsUnstable often to deal with OpenZFS’s tendency to lag behind current kernels quite a bit (where certain new kernel features are required to keep a new device running (I have been here), but once nixpkgs deprecates an old kernel users are required to go back to LTS kernels which straight up may not boot) & the official version support bump in the staging branches happens right before release, not while staging is being worked on so it’s always been a bit of a guessing game.
