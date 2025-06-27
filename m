From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos-rebuild-ng: add test when `withReexec`/`withNgSuffix` is used
Date: Fri, 27 Jun 2025 10:49:43 +0000
Message-ID: <420495.patch.31d8e6535b6b@nixpkgs.nixlore.dev>
In-Reply-To: <420495@nixpkgs.nixlore.dev>
References: <420495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420495/commits/31d8e6535b6b8c86629f3f02583fecf129e1618b
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is to make sure that we don't introduce regressions in those code
paths.
---
 pkgs/by-name/ni/nixos-rebuild-ng/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/package.nix b/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
index 020b9ae7694a..955ba82e420f 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
@@ -111,6 +111,10 @@ python3Packages.buildPythonApplication rec {
       };
 
       tests = {
+        with_reexec = nixos-rebuild-ng.override {
+          withReexec = true;
+          withNgSuffix = false;
+        };
         with_nix_latest = nixos-rebuild-ng.override {
           nix = nixVersions.latest;
         };
@@ -122,11 +126,9 @@ python3Packages.buildPythonApplication rec {
           nix = nixVersions.nix_2_3;
         };
         with_lix_latest = nixos-rebuild-ng.override {
-          # oldest / minimum supported version in nixpkgs
           nix = lixPackageSets.latest.lix;
         };
         with_lix_stable = nixos-rebuild-ng.override {
-          # oldest / minimum supported version in nixpkgs
           nix = lixPackageSets.stable.lix;
         };
 
