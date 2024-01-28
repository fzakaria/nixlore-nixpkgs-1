From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.maplibre-gl-native: fix build
Date: Sun, 28 Jan 2024 20:49:16 +0000
Message-ID: <283920.rc1468935528@nixpkgs.nixlore.dev>
In-Reply-To: <283920.patch.72d2419a4f75@nixpkgs.nixlore.dev>
References: <283920@nixpkgs.nixlore.dev> <283920.patch.72d2419a4f75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283920#discussion_r1468935528
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/maplibre-gl-native/default.nix b/pkgs/development/libraries/maplibre-gl-native/default.nix
> @@ -30,6 +31,11 @@ mkDerivation rec {
>        url = "https://git.alpinelinux.org/aports/plain/testing/mapbox-gl-native/0002-skip-license-check.patch?id=6751a93dca26b0b3ceec9eb151272253a2fe497e";
>        sha256 = "1yybwzxbvn0lqb1br1fyg7763p2h117s6mkmywkl4l7qg9daa7ba";
>      })
> +    (fetchpatch2 {
> +      name = "cstdint.patch";
> +      url = "https://git.alpinelinux.org/aports/plain/community/maplibre-gl-native/cstdint.patch?id=ae8edc6b02df388ef37a69c12a5df25dd8550238";

Could we get the patch from upstream instead of alpine linux?
https://github.com/maplibre/maplibre-native/commit/87025882ec733832d4314554c1d01efca9dbce0b
