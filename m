From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zap-chip-gui: unpin from electron 31
Date: Mon, 24 Feb 2025 20:25:17 +0000
Message-ID: <384858.patch.bd8f127d2b0f@nixpkgs.nixlore.dev>
In-Reply-To: <384858@nixpkgs.nixlore.dev>
References: <384858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384858/commits/bd8f127d2b0fa43acc8822b12c91815c5163e412
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream does not seem to care that this version of electron is EOL
---
 pkgs/by-name/za/zap-chip/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/za/zap-chip/package.nix b/pkgs/by-name/za/zap-chip/package.nix
index 8ccd3badb9df..882f72805bb1 100644
--- a/pkgs/by-name/za/zap-chip/package.nix
+++ b/pkgs/by-name/za/zap-chip/package.nix
@@ -1,16 +1,13 @@
 {
   lib,
   buildNpmPackage,
-  electron_31,
+  electron,
   fetchFromGitHub,
   writers,
   makeWrapper,
   withGui ? false,
 }:
 
-let
-  electron = electron_31;
-in
 buildNpmPackage rec {
   pname = "zap-chip";
   version = "2024.09.27";
