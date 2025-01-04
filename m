From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/21] gdlv: remove code for macOS < 11
Date: Sat, 04 Jan 2025 22:10:55 +0000
Message-ID: <370995.patch.0e742321a146@nixpkgs.nixlore.dev>
In-Reply-To: <370995@nixpkgs.nixlore.dev>
References: <370995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370995/commits/0e742321a1463ff2190def03e8baa29d52681b23
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gd/gdlv/package.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/by-name/gd/gdlv/package.nix b/pkgs/by-name/gd/gdlv/package.nix
index 3c7900c80a99..87858f7a6752 100644
--- a/pkgs/by-name/gd/gdlv/package.nix
+++ b/pkgs/by-name/gd/gdlv/package.nix
@@ -22,13 +22,6 @@ buildGoModule rec {
   vendorHash = null;
   subPackages = ".";
 
-  preBuild =
-    lib.optionalString
-      (stdenv.hostPlatform.isDarwin && lib.versionOlder stdenv.hostPlatform.darwinMinVersion "11.0")
-      ''
-        export MACOSX_DEPLOYMENT_TARGET=10.15
-      '';
-
   buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
     AppKit
     CoreGraphics
