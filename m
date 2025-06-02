From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: Add support for library forwarding
Date: Mon, 02 Jun 2025 15:57:57 +0000
Message-ID: <413255.rc2121582507@nixpkgs.nixlore.dev>
In-Reply-To: <413255.patch.c81e4553eb28@nixpkgs.nixlore.dev>
References: <413255@nixpkgs.nixlore.dev> <413255.patch.c81e4553eb28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413255#discussion_r2121582507
X-GitHub-Login: andre4ik3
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

Is there no way to make it work with normal `stdenv`? Because the normal aarch64-to-x86_64 `stdenv` is available as a binary cache, but the GCC13 one is not
