From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfsUnstable: 2.2.3-unstable-2024-02-12 -> 2.2.3
Date: Tue, 27 Feb 2024 23:12:00 +0000
Message-ID: <291402.rc1505128723@nixpkgs.nixlore.dev>
In-Reply-To: <291402.rc1501993460@nixpkgs.nixlore.dev>
References: <291402@nixpkgs.nixlore.dev> <291402.rc1501993460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291402#discussion_r1505128723
X-GitHub-Login: amarshall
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

One can always bypass kernelCompatible with allowBroken or applying patches to nixpkgs. Some relevant prior [discussion from 2021](https://github.com/NixOS/nixpkgs/pull/121113#issuecomment-829804882).
