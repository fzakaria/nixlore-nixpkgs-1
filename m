From: "emiliode" <eb531@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Change to fetchFromGithub
Date: Sat, 26 Oct 2024 21:54:24 +0000
Message-ID: <351533.patch.f2cee7be5ce1@nixpkgs.nixlore.dev>
In-Reply-To: <351533@nixpkgs.nixlore.dev>
References: <351533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351533/commits/f2cee7be5ce18005d28aaeddbdfce454676cdbd4
X-GitHub-Login: emiliode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/ipe/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/graphics/ipe/default.nix b/pkgs/applications/graphics/ipe/default.nix
index 0d905722d66a..aa12c5861f2e 100644
--- a/pkgs/applications/graphics/ipe/default.nix
+++ b/pkgs/applications/graphics/ipe/default.nix
@@ -1,7 +1,7 @@
 { lib
 , stdenv
 , makeDesktopItem
-, fetchurl
+, fetchFromGitHub
 , pkg-config
 , copyDesktopItems
 , cairo
@@ -25,9 +25,11 @@ stdenv.mkDerivation rec {
   pname = "ipe";
   version = "7.2.30";
 
-  src = fetchurl {
-    url = "https://github.com/otfried/ipe/archive/refs/tags/v${version}.tar.gz";
-    sha256 = "sha256-kihlDtxIrV3uq12SJy4kLpBvkNKSyQrxMqPyDZNUc1o=";
+  src = fetchFromGitHub {
+    owner = "otfried";
+    repo = "ipe";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-bvwEgEP/cinigixJr8e964sm6secSK+7Ul7WFfwM0gE=";
   };
 
   nativeBuildInputs = [ pkg-config copyDesktopItems wrapQtAppsHook ];
