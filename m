From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] gtkd: use finalAttrs
Date: Sun, 08 Jun 2025 17:10:03 +0000
Message-ID: <415071.patch.7c934589b3a7@nixpkgs.nixlore.dev>
In-Reply-To: <415071@nixpkgs.nixlore.dev>
References: <415071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415071/commits/7c934589b3a7a4cc8ec30416bcca8dd44726d13a
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gt/gtkd/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gt/gtkd/package.nix b/pkgs/by-name/gt/gtkd/package.nix
index da37f645e954..cea854b2e38d 100644
--- a/pkgs/by-name/gt/gtkd/package.nix
+++ b/pkgs/by-name/gt/gtkd/package.nix
@@ -23,14 +23,14 @@
 let
   inherit (gst_all_1) gstreamer gst-plugins-base gst-plugins-bad;
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "gtkd";
   version = "3.11.0";
 
   src = fetchFromGitHub {
     owner = "gtkd-developers";
     repo = "GtkD";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-UpPoskHtnI4nUOKdLorK89grgUUPrCvO4zrAl9LfjHA=";
   };
 
@@ -150,7 +150,7 @@ stdenv.mkDerivation rec {
   makeFlags = [
     "prefix=${placeholder "out"}"
     "PKG_CONFIG=${pkg-config}/bin/${pkg-config.targetPrefix}pkg-config"
-    "GTKD_VERSION=${version}"
+    "GTKD_VERSION=${finalAttrs.version}"
   ];
 
   # The .pc files does not declare an `includedir=`, so the multiple
@@ -172,4 +172,4 @@ stdenv.mkDerivation rec {
     license = lib.licenses.lgpl3Plus;
     platforms = with lib.platforms; linux ++ darwin;
   };
-}
+})
