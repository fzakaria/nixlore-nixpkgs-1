From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elvis: unbreak darwin
Date: Sat, 19 Apr 2025 22:54:17 +0000
Message-ID: <400092.rc2051596029@nixpkgs.nixlore.dev>
In-Reply-To: <400092.rc2051501576@nixpkgs.nixlore.dev>
References: <400092@nixpkgs.nixlore.dev> <400092.rc2051501576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400092#discussion_r2051596029
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/elvis/package.nix b/pkgs/by-name/el/elvis/package.nix
> @@ -40,6 +40,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  # linux pkgsLLVM.elvis builds fine, but darwin struggles
> +  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
> +    NIX_CFLAGS_COMPILE = lib.concatStringsSep " " [
> +      "-std=c11"
> +      "-Wno-error=implicit-function-declaration"
> +      "-Wno-error=implicit-int"
> +    ];
> +  };

It does not, this fix is darwin only. my go-to check before building on darwin is ensuring pkgsLLVM works
