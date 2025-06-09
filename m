From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: Add support for library forwarding
Date: Mon, 09 Jun 2025 14:46:49 +0000
Message-ID: <413255.rc2135865172@nixpkgs.nixlore.dev>
In-Reply-To: <413255.rc2121582507@nixpkgs.nixlore.dev>
References: <413255@nixpkgs.nixlore.dev> <413255.rc2121582507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413255#discussion_r2135865172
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

Turns out it only needed the libstdc++ headers to be added for the GuestLibs `thunkgen` step (though it's a bit weird this wasn't required for gcc13).
