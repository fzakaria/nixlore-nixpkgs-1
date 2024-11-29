From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: fix strictDeps
Date: Fri, 29 Nov 2024 17:18:32 +0000
Message-ID: <358487.rc1863796966@nixpkgs.nixlore.dev>
In-Reply-To: <358487.rc1857527602@nixpkgs.nixlore.dev>
References: <358487@nixpkgs.nixlore.dev> <358487.rc1857527602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358487#discussion_r1863796966
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -1,6 +1,6 @@
>  { lib, stdenv, fetchurl, fetchpatch, python3Packages, zlib, pkg-config, glib, overrideSDK, buildPackages
>  , pixman, vde2, alsa-lib, flex, pcre2
> -, bison, lzo, snappy, libaio, libtasn1, gnutls, nettle, curl, dtc, ninja, meson
> +, bison, lzo, snappy, libaio, libtasn1, gnutls, nettle, curl, dtc, ninja, meson, perl

I caught this problem by settings `nixpkgs.config.strictDepsByDefault` to true. There is more info in this issue: https://github.com/NixOS/nixpkgs/issues/178468

For why this happens to qemu specifically, my assumption is one of its dependencies propagates buildInputs/nativeBuildInputs incorrectly, but it's not surfaced when `strictDeps` is false.
