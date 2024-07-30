From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpsbabel: 1.8.0 -> 1.10.0
Date: Tue, 30 Jul 2024 14:19:21 +0000
Message-ID: <330900.rc1697056128@nixpkgs.nixlore.dev>
In-Reply-To: <330900.patch.1142fbb65841@nixpkgs.nixlore.dev>
References: <330900@nixpkgs.nixlore.dev> <330900.patch.1142fbb65841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330900#discussion_r1697056128
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gpsbabel/default.nix b/pkgs/applications/misc/gpsbabel/default.nix
> @@ -1,96 +1,107 @@
> [...]
> -  ] ++ lib.optionals (withGUI && !withMapPreview) [
> -    "CONFIG+=disable-mappreview"
> +  cmakeFlags = [
> +    "-DGPSBABEL_WITH_LIBUSB=pkgconfig"
> +    "-DGPSBABEL_WITH_SHAPELIB=pkgconfig"
> +    "-DGPSBABEL_WITH_ZLIB=pkgconfig"
> +  ] ++ lib.optionals (!withMapPreview) [
> +    "-DGPSBABEL_MAPPREVIEW=OFF"

```suggestion
    (lib.cmakeFeature "GPSBABEL_WITH_LIBUSB" "pkgconfig")
    (lib.cmakeFeature "GPSBABEL_WITH_SHAPELIB" "pkgconfig")
    (lib.cmakeFeature "GPSBABEL_WITH_ZLIB" "pkgconfig")
    (lib.cmakeBool "GPSBABEL_MAPPREVIEW" withMapPreview)
```
