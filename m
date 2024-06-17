From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] losslesscut-bin: *-dmg: unpack with _7zz instead of undmg
Date: Mon, 17 Jun 2024 18:27:18 +0000
Message-ID: <320591.patch.2b421d64d22a@nixpkgs.nixlore.dev>
In-Reply-To: <320591@nixpkgs.nixlore.dev>
References: <320591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320591/commits/2b421d64d22ad8ac4b4d97db00ec96031d6bc6db
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Support both HFS and Zstd format with 7zz.

(cherry picked from commit 809e6a82a49daae236f02f7c509a85be56d76735)
---
 pkgs/applications/video/losslesscut-bin/build-from-dmg.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/losslesscut-bin/build-from-dmg.nix b/pkgs/applications/video/losslesscut-bin/build-from-dmg.nix
index 9b3a91b9d029..52a53c5bca25 100644
--- a/pkgs/applications/video/losslesscut-bin/build-from-dmg.nix
+++ b/pkgs/applications/video/losslesscut-bin/build-from-dmg.nix
@@ -1,7 +1,7 @@
 { lib
 , stdenvNoCC
 , fetchurl
-, undmg
+, _7zz
 , pname
 , version
 , hash
@@ -19,7 +19,7 @@ in
 stdenvNoCC.mkDerivation {
   inherit pname version src;
 
-  nativeBuildInputs = [ undmg ];
+  nativeBuildInputs = [ _7zz ];
 
   sourceRoot = "LosslessCut.app";
 
