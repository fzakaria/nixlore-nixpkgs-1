From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php8{1-4}Extensions.pinba: fix compilation with gcc 14
Date: Sun, 26 Jan 2025 21:05:30 +0000
Message-ID: <377118.rc1929872532@nixpkgs.nixlore.dev>
In-Reply-To: <377118.patch.65a7161c50b0@nixpkgs.nixlore.dev>
References: <377118@nixpkgs.nixlore.dev> <377118.patch.65a7161c50b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377118#discussion_r1929872532
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/pinba/default.nix b/pkgs/development/php-packages/pinba/default.nix
> @@ -15,6 +15,10 @@ buildPecl rec {
>      sha256 = "0wqcqq6sb51wiawa37hbd1h9dbvmyyndzdvz87xqji7lpr9vn8jy";
>    };
>  
> +  # Fix GCC 14 build.
> +  # from incompatible pointer type [-Wincompatible-pointer-types
> +  env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";

I think it's not the first time we have to do that (see 5d0b417dcb20a24e1584a9e34d2f6e411d326e2a). I am wondering if we shouldn't add this by default in `buildPecl` builder. WDYT @piotrkwiecinski, @jtojnar ?
