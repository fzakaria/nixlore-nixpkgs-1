From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] spotifyd: add version test
Date: Fri, 12 Jul 2024 22:31:41 +0000
Message-ID: <326670.patch.94a6fbf3213f@nixpkgs.nixlore.dev>
In-Reply-To: <326670@nixpkgs.nixlore.dev>
References: <326670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326670/commits/94a6fbf3213f8e0599a92b2b451191df6865e11b
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spotifyd/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/sp/spotifyd/package.nix b/pkgs/by-name/sp/spotifyd/package.nix
index ff4c03e28e33..679a15ecb37f 100644
--- a/pkgs/by-name/sp/spotifyd/package.nix
+++ b/pkgs/by-name/sp/spotifyd/package.nix
@@ -16,6 +16,8 @@
   withKeyring ? false,
   dbus,
   nix-update-script,
+  testers,
+  spotifyd,
 }:
 
 rustPackages.rustPlatform.buildRustPackage rec {
@@ -51,6 +53,10 @@ rustPackages.rustPlatform.buildRustPackage rec {
   doCheck = false;
 
   passthru = {
+    tests.version = testers.testVersion {
+      package = spotifyd;
+      version = builtins.head (lib.splitString "-" version);
+    };
     updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
   };
 
