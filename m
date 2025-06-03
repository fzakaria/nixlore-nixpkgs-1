From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vips: build against libpng
Date: Tue, 03 Jun 2025 18:31:32 +0000
Message-ID: <413681.patch.d6e5e37b53fe@nixpkgs.nixlore.dev>
In-Reply-To: <413681@nixpkgs.nixlore.dev>
References: <413681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413681/commits/d6e5e37b53fe9e81de7d1b2ea59168f3ca71ed28
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the upstream README, vips supports both spng and libpng backends [1].
While spng claims to be a "modern libpng alternative",
this claim is questionable: spng is unmaintained since 2023,
while libpng receives commits every couple days.
`libpng` releases every few months and is actively monitored for security issues.
As such, it currently makes little sense to use spng instead.

[1] https://github.com/libvips/libvips/blob/67eb11bf124b2c0bb9ac16bbe36d25f8da0f96f8/README.md?plain=1#L205-L208
---
 pkgs/by-name/vi/vips/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/vips/package.nix b/pkgs/by-name/vi/vips/package.nix
index b93504cd8443..70f3f8295066 100644
--- a/pkgs/by-name/vi/vips/package.nix
+++ b/pkgs/by-name/vi/vips/package.nix
@@ -32,7 +32,7 @@
   libjpeg,
   libjxl,
   librsvg,
-  libspng,
+  libpng,
   libtiff,
   libwebp,
   matio,
@@ -105,7 +105,7 @@ stdenv.mkDerivation (finalAttrs: {
     libjpeg
     libjxl
     librsvg
-    libspng
+    libpng
     libtiff
     libwebp
     matio
@@ -125,6 +125,7 @@ stdenv.mkDerivation (finalAttrs: {
     [
       (lib.mesonEnable "pdfium" false)
       (lib.mesonEnable "nifti" false)
+      (lib.mesonEnable "spng" false)
       (lib.mesonEnable "introspection" withIntrospection)
     ]
     ++ lib.optional (!stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isFreeBSD) (
