From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: Add support for library forwarding
Date: Mon, 02 Jun 2025 17:22:01 +0000
Message-ID: <413255.rc2121750950@nixpkgs.nixlore.dev>
In-Reply-To: <413255.rc2121582507@nixpkgs.nixlore.dev>
References: <413255@nixpkgs.nixlore.dev> <413255.rc2121582507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413255#discussion_r2121750950
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
> @@ -11,19 +11,98 @@
> [...]
>  
> +let
> +  pkgsCross32 = pkgsCross.gnu32;
> +  pkgsCross64 = pkgsCross.gnu64;
> +  devRootFSBase = buildEnv {
> +    name = "fex-dev-rootfs";
> +    paths = [
> +      # later stdenv seems to have shuffled around the headers

Most definitely doable with normal `stdenv`. During my initial development in a nix-shell it was defaulting to GCC13 for some reason though (maybe GCC14 is only used in nixpkgs git?), so that's what I stuck with for this initial PR.

The header layout is different in the newer package, so someone needs to figure out what exact packages to use here. Coming up with `cc.libc_dev` and `cc.cc` took me a lot of trial'n error for GCC13 since I'm not too familiar with how exactly the nix packages are divided up.
