From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mlibc: init at 7.0.0
Date: Sun, 27 Sep 2026 10:14:08 +0000
Message-ID: <371092.rc4114952034@nixpkgs.nixlore.dev>
In-Reply-To: <371092.rc4112405807@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev> <371092.rc4112405807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092#discussion_r4114952034
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ml/mlibc/package.nix b/pkgs/by-name/ml/mlibc/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +  meson,
> +  ninja,
> +  pkg-config,
> +  linuxHeaders,
> +  headersOnly ? false,
> +}:
> +let
> +  stdenv = if headersOnly then stdenvNoCC else stdenvNoLibc;

will mark broken, only -mlibc targets should be used for building mlibc. building mlibc against the native stdenvNoLibc gcc isn't possible because stdenvNoLibc doesn't have C++ enabled except in -mlibc targets (and enabling C++ for other targets broke building musl when I tested it over a year ago)
