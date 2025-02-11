From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gpt4all: drop unnecessary dependencies
Date: Tue, 11 Feb 2025 22:27:37 +0000
Message-ID: <381298.patch.4cb05a71134f@nixpkgs.nixlore.dev>
In-Reply-To: <381298@nixpkgs.nixlore.dev>
References: <381298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381298/commits/4cb05a71134f633a465a20bcbd39a7ab7b838eff
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpt4all/package.nix | 27 +++++++++------------------
 1 file changed, 9 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/gp/gpt4all/package.nix b/pkgs/by-name/gp/gpt4all/package.nix
index 61921ee2d068..ec3fc70a8e00 100644
--- a/pkgs/by-name/gp/gpt4all/package.nix
+++ b/pkgs/by-name/gp/gpt4all/package.nix
@@ -5,14 +5,9 @@
   fetchFromGitHub,
   fetchurl,
   cmake,
-  boost,
-  fmt,
-  duckx,
-  expected-lite,
-  optional-lite,
-  string-view-lite,
-  variant-lite,
   qt6,
+  duckx,
+  fmt,
   shaderc,
   vulkan-headers,
   wayland,
@@ -61,20 +56,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs =
     [
-      expected-lite
-      optional-lite
-      string-view-lite
-      variant-lite
-      boost
-      fmt
       duckx
-      qt6.qtwayland
-      qt6.qtquicktimeline
-      qt6.qtsvg
-      qt6.qthttpserver
-      qt6.qtwebengine
+      fmt
       qt6.qt5compat
+      qt6.qtbase
+      qt6.qtdeclarative
+      qt6.qthttpserver
+      qt6.qtsvg
       qt6.qttools
+      qt6.qtwayland
+      qt6.qtwebengine
       shaderc
       vulkan-headers
       wayland
