From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/34] libiio: Fix build with libxml2 2.12
Date: Tue, 21 Nov 2023 21:30:40 +0000
Message-ID: <269060.patch.bb7d33c1a7bb@nixpkgs.nixlore.dev>
In-Reply-To: <269060@nixpkgs.nixlore.dev>
References: <269060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269060/commits/bb7d33c1a7bbe9a7db62cbc858ab566fea60d894
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libiio/default.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libiio/default.nix b/pkgs/development/libraries/libiio/default.nix
index 8adc01512040..e00f68d88894 100644
--- a/pkgs/development/libraries/libiio/default.nix
+++ b/pkgs/development/libraries/libiio/default.nix
@@ -1,5 +1,6 @@
 { stdenv
 , fetchFromGitHub
+, fetchpatch
 , cmake
 , flex
 , bison
@@ -31,7 +32,16 @@ stdenv.mkDerivation rec {
 
   # Revert after https://github.com/NixOS/nixpkgs/issues/125008 is
   # fixed properly
-  patches = [ ./cmake-fix-libxml2-find-package.patch ];
+  patches = [
+    ./cmake-fix-libxml2-find-package.patch
+
+    # Fix build with libxml 2.12
+    #https://github.com/analogdevicesinc/libiio/pull/1103
+    (fetchpatch {
+      url = "https://github.com/analogdevicesinc/libiio/commit/b1170cacff24cdfd3858edc2285c51cadef11488.patch";
+      hash = "sha256-YPNhGT/dV1Bd+ry/w6E9GfoD0Ly94MFZi1bHI47wAQc=";
+    })
+  ];
 
   nativeBuildInputs = [
     cmake
