From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/20] nixVersions.git: Bump to latest
Date: Tue, 08 Apr 2025 19:29:37 +0000
Message-ID: <397199.patch.613a0cf5b630@nixpkgs.nixlore.dev>
In-Reply-To: <397199@nixpkgs.nixlore.dev>
References: <397199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397199/commits/613a0cf5b630560e1f203113eda83c37e878c9b6
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On master it was removed and then reintroduced (in the commmit we are
cherry-picking). For the 24.11 backport, this just becomes a simpler
bump.

(cherry picked from commit 6d3624e305d6de091685cefe214b0df8c3bade5f)
---
 pkgs/tools/package-management/nix/default.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index a163db9cc142..5e0d3118a202 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -244,18 +244,20 @@ lib.makeExtensible (
 
       nix_2_28 = addTests "nix_2_28" self.nixComponents_2_28.nix-everything;
 
-      git = common rec {
-        version = "2.25.0";
-        suffix = "pre20241101_${lib.substring 0 8 src.rev}";
+      nixComponents_git = nixDependencies.callPackage ./modular/packages.nix rec {
+        version = "2.29pre20250407_${lib.substring 0 8 src.rev}";
+        inherit (self.nix_2_24.meta) maintainers;
+        otherSplices = generateSplicesForNixComponents "nixComponents_git";
         src = fetchFromGitHub {
           owner = "NixOS";
           repo = "nix";
-          rev = "2e5759e3778c460efc5f7cfc4cb0b84827b5ffbe";
-          hash = "sha256-E1Sp0JHtbD1CaGO3UbBH6QajCtOGqcrVfPSKL0n63yo=";
+          rev = "73d3159ba0b4b711c1f124a587f16e2486d685d7";
+          hash = "sha256-9wJXUGqXIqMjNyKWJKCcxrDHM/KxDkvJMwo6S3s+WuM=";
         };
-        self_attribute_name = "git";
       };
 
+      git = addTests "git" self.nixComponents_git.nix-everything;
+
       latest = self.nix_2_24;
 
       # The minimum Nix version supported by Nixpkgs
