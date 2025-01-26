From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php8{1-4}Extensions.pinba: fix compilation with gcc 14
Date: Sun, 26 Jan 2025 21:06:52 +0000
Message-ID: <377118.rc1929872703@nixpkgs.nixlore.dev>
In-Reply-To: <377118.rc1929872532@nixpkgs.nixlore.dev>
References: <377118@nixpkgs.nixlore.dev> <377118.rc1929872532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377118#discussion_r1929872703
X-GitHub-Login: piotrkwiecinski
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

It's a workaround. In general it should be fixed upstream but this extension hasn't been updated for 3-4 years.
