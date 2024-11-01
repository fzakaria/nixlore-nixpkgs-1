From: "felixscheinost" <felixscheinost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runInLinuxVM: add `hostPkgs`
Date: Fri, 01 Nov 2024 18:28:30 +0000
Message-ID: <352946.rc1826162039@nixpkgs.nixlore.dev>
In-Reply-To: <352946.patch.5b461936e961@nixpkgs.nixlore.dev>
References: <352946@nixpkgs.nixlore.dev> <352946.patch.5b461936e961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352946#discussion_r1826162039
X-GitHub-Login: felixscheinost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
> @@ -1,5 +1,14 @@
> [...]
>  , pkgs
> +
> +# pkgs used outside the VM
> +# (similar to NixOS's `virtualisation.host.pkgs` option)
> +# using over `buildPackages` as currently `nix-build -E '(import <nixpkgs> { }).pkgsCross.aarch64-multiplatform.buildPackages.qemu_kvm'`
> +# fails on aarch64-darwin with `error: Don't know how to run aarch64-unknown-linux-gnu executables.`
> +, hostPkgs ? pkgs.buildPackages
> +

Overall there are 4 packages which need to comre from `hostPkgs`:

 - `qemu_kvm`
 - `bash`  for `builder`
 - `coreutils` for `run-vm`
 - `writeText` for `run-vm`
