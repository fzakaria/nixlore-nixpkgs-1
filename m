From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] apparmor: 4.0.3 -> 4.1.0, rewrite
Date: Mon, 21 Apr 2025 08:21:46 +0000
Message-ID: <400430.rc2052122659@nixpkgs.nixlore.dev>
In-Reply-To: <400430.patch.1d315c8bb16c@nixpkgs.nixlore.dev>
References: <400430@nixpkgs.nixlore.dev> <400430.patch.1d315c8bb16c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400430#discussion_r2052122659
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libapparmor/package.nix b/pkgs/by-name/li/libapparmor/package.nix
> @@ -0,0 +1,154 @@
> [...]
> +        hash = "sha256-oj6mGw/gvoRGpJqw72Lk6LJuurg8efjiV1pvZYbXz6A=";
> +      };
> +
> +      patches = lib.optional stdenv.hostPlatform.isMusl (fetchpatch {
> +        url = "https://git.alpinelinux.org/aports/plain/testing/apparmor/0003-Added-missing-typedef-definitions-on-parser.patch?id=74b8427cc21f04e32030d047ae92caa618105b53";
> +        name = "0003-Added-missing-typedef-definitions-on-parser.patch";
> +        sha256 = "0yyaqz8jlmn1bm37arggprqz0njb4lhjni2d9c8qfqj0kll0bam0";
> +      });

This patch seems to no longer be required, `pkgsMusl.apparmor-parser` builds without it on my machine, though it fails later during `checkPhase` for unrelated reasons.
