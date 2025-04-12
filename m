From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pdfpc: 4.6.0 -> 4.7.0
Date: Sat, 12 Apr 2025 06:52:22 +0000
Message-ID: <398076.patch.86471c0cdef0@nixpkgs.nixlore.dev>
In-Reply-To: <398076@nixpkgs.nixlore.dev>
References: <398076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398076/commits/86471c0cdef020b8fb57dad2e2883e6eee79818c
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pdfpc/pdfpc/compare/v4.6.0...v4.7.0

Since https://github.com/pdfpc/pdfpc/pull/728,
libsoup3 (and thus webkitgtk_4_1) is supported.

The two previously applied patches are included in the release, see:
https://github.com/pdfpc/pdfpc/commit/d38edfac63bec54173b4b31eae5c7fb46cd8f714
https://github.com/pdfpc/pdfpc/pull/716/commits/29a5d226f62ae081de5ee779baef827b51e3841c
---
 pkgs/applications/misc/pdfpc/default.nix | 24 ++++--------------------
 1 file changed, 4 insertions(+), 20 deletions(-)

diff --git a/pkgs/applications/misc/pdfpc/default.nix b/pkgs/applications/misc/pdfpc/default.nix
index 661117bcaace..8defab142758 100644
--- a/pkgs/applications/misc/pdfpc/default.nix
+++ b/pkgs/applications/misc/pdfpc/default.nix
@@ -16,7 +16,7 @@
   gobject-introspection,
   wrapGAppsHook3,
   qrencode,
-  webkitgtk_4_0,
+  webkitgtk_4_1,
   discount,
   json-glib,
   fetchpatch,
@@ -24,13 +24,13 @@
 
 stdenv.mkDerivation rec {
   pname = "pdfpc";
-  version = "4.6.0";
+  version = "4.7.0";
 
   src = fetchFromGitHub {
     repo = "pdfpc";
     owner = "pdfpc";
     rev = "v${version}";
-    hash = "sha256-5HFmbVsNajMwo+lBe9kJcJyQGe61N6Oy2CI/WJwmSE4=";
+    hash = "sha256-fPhCrn1ELC03/II+e021BUNJr1OKCBIcFCM7z+2Oo+s=";
   };
 
   nativeBuildInputs = [
@@ -52,27 +52,11 @@ stdenv.mkDerivation rec {
     (gst-plugins-good.override { gtkSupport = true; })
     gst-libav
     qrencode
-    webkitgtk_4_0
+    webkitgtk_4_1
     discount
     json-glib
   ];
 
-  patches = [
-    # needed for compiling pdfpc 4.6.0 with vala 0.56.7, see
-    # https://github.com/pdfpc/pdfpc/issues/686
-    # https://github.com/pdfpc/pdfpc/pull/687
-    (fetchpatch {
-      url = "https://github.com/pdfpc/pdfpc/commit/d38edfac63bec54173b4b31eae5c7fb46cd8f714.diff";
-      hash = "sha256-KC2oyzcwU2fUmxaed8qAsKcePwR5KcXgpVdstJg8KmU=";
-    })
-    # Allow compiling with markdown3
-    # https://github.com/pdfpc/pdfpc/pull/716
-    (fetchpatch {
-      url = "https://github.com/pdfpc/pdfpc/commit/08e66b9d432e9598c1ee9a78b2355728036ae1a1.patch";
-      hash = "sha256-SKH2GQ5/6Is36xOFmSs89Yw/w7Fnma3FrNqwjOlUQKM=";
-    })
-  ];
-
   cmakeFlags = lib.optional stdenv.hostPlatform.isDarwin (lib.cmakeBool "MOVIES" false);
 
   meta = with lib; {
