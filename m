From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprgraphics: revert switch to spng
Date: Tue, 03 Jun 2025 18:31:39 +0000
Message-ID: <413682.patch.d289737a1078@nixpkgs.nixlore.dev>
In-Reply-To: <413682@nixpkgs.nixlore.dev>
References: <413682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413682/commits/d289737a10780f76e5bcd9ea23e9758c4dc74c9f
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream switched to spng in https://github.com/hyprwm/hyprgraphics/commit/0c11438de462ebafc1d098bb89deb661e5d2dee0.
This change was entirely unexplained: cairo supports loading PNGs.
More importantly, spng is basically unmaintained.
Adding dependencies on it should be avoided, especially considering
the hyprgraphics implementation for loading PNGs has security issues (https://github.com/hyprwm/hyprgraphics/commit/12cd7034e441a5ebfdef1a090c0788413b4a635b).

While this patch might look hacky, upstream introducing unaddressed
security issues and additional external libraries without explanation
is not exactly good style either. This patch is also partially motivated
by libspng finally failing to build on current staging-next.
---
 pkgs/by-name/hy/hyprgraphics/package.nix      |   6 +-
 .../by-name/hy/hyprgraphics/remove-spng.patch | 115 ++++++++++++++++++
 2 files changed, 119 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/hy/hyprgraphics/remove-spng.patch

diff --git a/pkgs/by-name/hy/hyprgraphics/package.nix b/pkgs/by-name/hy/hyprgraphics/package.nix
index a20fa4fc1679..4fc7fea90e5d 100644
--- a/pkgs/by-name/hy/hyprgraphics/package.nix
+++ b/pkgs/by-name/hy/hyprgraphics/package.nix
@@ -10,7 +10,6 @@
   hyprutils,
   libjpeg,
   libjxl,
-  libspng,
   libwebp,
   pixman,
 }:
@@ -26,6 +25,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-prQ5JKopXtzCMX2eT3dXbaVvGmzjMRE2bXStQDdazpM=";
   };
 
+  patches = [
+    ./remove-spng.patch
+  ];
+
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -37,7 +40,6 @@ stdenv.mkDerivation (finalAttrs: {
     hyprutils
     libjpeg
     libjxl
-    libspng
     libwebp
     pixman
   ];
diff --git a/pkgs/by-name/hy/hyprgraphics/remove-spng.patch b/pkgs/by-name/hy/hyprgraphics/remove-spng.patch
new file mode 100644
index 000000000000..d221745d7ad6
--- /dev/null
+++ b/pkgs/by-name/hy/hyprgraphics/remove-spng.patch
@@ -0,0 +1,115 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 958b7c0..6754f89 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -48,7 +48,7 @@ pkg_check_modules(
+   libjpeg
+   libwebp
+   libmagic
+-  spng)
++)
+ 
+ pkg_check_modules(
+   JXL
+diff --git a/src/image/formats/Png.cpp b/src/image/formats/Png.cpp
+index 9651da8..f572c35 100644
+--- a/src/image/formats/Png.cpp
++++ b/src/image/formats/Png.cpp
+@@ -1,93 +1,17 @@
+ #include "Png.hpp"
+-#include <spng.h>
+-#include <vector>
+-#include <fstream>
++#include <cairo.h>
+ #include <filesystem>
+-#include <cstdint>
+ #include <hyprutils/utils/ScopeGuard.hpp>
+ using namespace Hyprutils::Utils;
+ 
+-static std::vector<unsigned char> readBinaryFile(const std::string& filename) {
+-    std::ifstream f(filename, std::ios::binary);
+-    if (!f.good())
+-        return {};
+-    f.unsetf(std::ios::skipws);
+-    return {std::istreambuf_iterator<char>(f), std::istreambuf_iterator<char>()};
+-}
+-
+ std::expected<cairo_surface_t*, std::string> PNG::createSurfaceFromPNG(const std::string& path) {
+     if (!std::filesystem::exists(path))
+         return std::unexpected("loading png: file doesn't exist");
+ 
+-    spng_ctx*   ctx = spng_ctx_new(0);
+-
+-    CScopeGuard x([&] { spng_ctx_free(ctx); });
+-
+-    const auto  PNGCONTENT = readBinaryFile(path);
+-
+-    if (PNGCONTENT.empty())
+-        return std::unexpected("loading png: file content was empty (bad file?)");
+-
+-    spng_set_png_buffer(ctx, PNGCONTENT.data(), PNGCONTENT.size());
+-
+-    spng_ihdr ihdr{0};
+-    if (int ret = spng_get_ihdr(ctx, &ihdr); ret)
+-        return std::unexpected(std::string{"loading png: spng_get_ihdr failed: "} + spng_strerror(ret));
+-
+-    int fmt = SPNG_FMT_PNG;
+-    if (ihdr.color_type == SPNG_COLOR_TYPE_INDEXED)
+-        fmt = SPNG_FMT_RGB8;
+-
+-    size_t imageLength = 0;
+-    if (int ret = spng_decoded_image_size(ctx, fmt, &imageLength); ret)
+-        return std::unexpected(std::string{"loading png: spng_decoded_image_size failed: "} + spng_strerror(ret));
+-
+-    uint8_t* imageData = (uint8_t*)malloc(imageLength);
+-
+-    if (!imageData)
+-        return std::unexpected("loading png: mallocing failed, out of memory?");
+-
+-    // TODO: allow proper decode of high bitrate images
+-    bool succeededDecode = false;
+-    int  ret             = spng_decode_image(ctx, imageData, imageLength, SPNG_FMT_RGBA8, 0);
+-    if (!ret)
+-        succeededDecode = true;
+-
+-    if (!succeededDecode && ret == SPNG_EBUFSIZ) {
+-        // hack, but I don't know why decoded_image_size is sometimes wrong
+-        imageLength = ihdr.height * ihdr.width * 4 /* FIXME: this is wrong if we doing >32bpp!!!! */;
+-        imageData   = (uint8_t*)realloc(imageData, imageLength);
+-
+-        ret = spng_decode_image(ctx, imageData, imageLength, SPNG_FMT_RGBA8, 0);
+-    }
+-
+-    if (!ret)
+-        succeededDecode = true;
+-
+-    if (!succeededDecode) {
+-        free(imageData);
+-        return std::unexpected(std::string{"loading png: spng_decode_image failed: "} + spng_strerror(ret) + " (bad image?)");
+-    }
+-
+-    // convert RGBA8888 -> ARGB8888 premult for cairo
+-    for (size_t i = 0; i < imageLength; i += 4) {
+-        uint8_t r, g, b, a;
+-        a = ((*((uint32_t*)(imageData + i))) & 0xFF000000) >> 24;
+-        b = ((*((uint32_t*)(imageData + i))) & 0x00FF0000) >> 16;
+-        g = ((*((uint32_t*)(imageData + i))) & 0x0000FF00) >> 8;
+-        r = (*((uint32_t*)(imageData + i))) & 0x000000FF;
+-
+-        r *= ((float)a / 255.F);
+-        g *= ((float)a / 255.F);
+-        b *= ((float)a / 255.F);
+-
+-        *((uint32_t*)(imageData + i)) = (((uint32_t)a) << 24) | (((uint32_t)r) << 16) | (((uint32_t)g) << 8) | (uint32_t)b;
+-    }
+-
+-    auto CAIROSURFACE = cairo_image_surface_create_for_data(imageData, CAIRO_FORMAT_ARGB32, ihdr.width, ihdr.height, ihdr.width * 4);
++    auto CAIROSURFACE = cairo_image_surface_create_from_png(path.c_str());
+ 
+     if (!CAIROSURFACE)
+         return std::unexpected("loading png: cairo failed");
+ 
+     return CAIROSURFACE;
+-}
+\ No newline at end of file
++}
