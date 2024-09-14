From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qemu: fix static build
Date: Sat, 14 Sep 2024 17:14:46 +0000
Message-ID: <333923.rc1759768961@nixpkgs.nixlore.dev>
In-Reply-To: <333923.patch.8115bafc7417@nixpkgs.nixlore.dev>
References: <333923@nixpkgs.nixlore.dev> <333923.patch.8115bafc7417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333923#discussion_r1759768961
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -127,6 +129,9 @@ stdenv.mkDerivation (finalAttrs: {
>      ++ lib.optionals capstoneSupport [ capstone ]
>      ++ lib.optionals (!userOnly) [ dtc ];
>  
> +  # a private dependency of PAM which is not linked explicitly in static builds
> +  env.NIX_LDFLAGS = lib.optionalString (stdenv.hostPlatform.isStatic && stdenv.isLinux) " -laudit ";

That sounds like a pkg-config problem we should fix in pam (or in QEMU's meson.build if it's not using pkg-config).
