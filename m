From: "N-R-K" <N-R-K@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/14]_u-config:_0.33.1_=E2=86=92_0.34.0?=
Date: Sun, 06 Apr 2025 20:46:30 +0000
Message-ID: <396618.rc2030266552@nixpkgs.nixlore.dev>
In-Reply-To: <396618.patch.2eb1e8a66d78@nixpkgs.nixlore.dev>
References: <396618@nixpkgs.nixlore.dev> <396618.patch.2eb1e8a66d78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396618#discussion_r2030266552
X-GitHub-Login: N-R-K
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/u-/u-config-unwrapped/package.nix b/pkgs/by-name/u-/u-config-unwrapped/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://github.com/skeeto/u-config/releases/download/v0.33.3/u-config-${finalAttrs.version}.tar.gz";
> +    hash = "sha256-wtSGgU99/UJ06Ww5+tmorhBx70It+cvfp2EO8fCH9ew=";
> +  };
> +
> +  pkgM4 = fetchurl {
> +    url = "https://gitlab.freedesktop.org/pkg-config/pkg-config/-/raw/eb866ade77d933c3237a5c9e2114ca65c3baa537/pkg.m4.in";

Better to use an updated one from `pkgconf` which has some additional stuff. I've been using [this one](https://github.com/pkgconf/pkgconf/raw/refs/tags/pkgconf-1.9.5/pkg.m4).

But regardless of which one you pick, both of these are licensed under "GPL-2-or-later (with autoconf exception)". So if you add it here, you need to add that to the pkg's license as well.
