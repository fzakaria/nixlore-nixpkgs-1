From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs_2_1: init at 2.1.13
Date: Fri, 24 Nov 2023 14:49:22 +0000
Message-ID: <269452.rc1404433069@nixpkgs.nixlore.dev>
In-Reply-To: <269452.rc1404396742@nixpkgs.nixlore.dev>
References: <269452@nixpkgs.nixlore.dev> <269452.rc1404396742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269452#discussion_r1404433069
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/2_1.nix b/pkgs/os-specific/linux/zfs/2_1.nix
> @@ -0,0 +1,40 @@
> [...]
> +} @ args:
> +
> +let
> +  stdenv' = if kernel == null then stdenv else kernel.stdenv;
> +in
> +callPackage ./generic.nix args {
> +  # You have to ensure that in `pkgs/top-level/linux-kernels.nix`
> +  # this attribute is the correct one for this package.

Not really, I leave this open on purpose because you might have a reason to use an invalid attribute locally for testing.
