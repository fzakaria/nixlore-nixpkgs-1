From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php81Extensions.meminfo: unstable-2022-03-25 -> 1.1.1-unstable-2022-03-25
Date: Sat, 10 Feb 2024 20:30:11 +0000
Message-ID: <287860.patch.e6a07d71580a@nixpkgs.nixlore.dev>
In-Reply-To: <287860@nixpkgs.nixlore.dev>
References: <287860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287860/commits/e6a07d71580ac60690eaf195f0d7a05ffa48ebb4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/php/build-pecl.nix             | 2 +-
 pkgs/development/php-packages/meminfo/default.nix | 5 ++++-
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/php/build-pecl.nix b/pkgs/build-support/php/build-pecl.nix
index 79faa2c7700a..be02be6c76ed 100644
--- a/pkgs/build-support/php/build-pecl.nix
+++ b/pkgs/build-support/php/build-pecl.nix
@@ -65,7 +65,7 @@ stdenv.mkDerivation (
       # PHP extensions correctly.
       # See the corresponding PR: https://github.com/Mic92/nix-update/pull/123
       isPhpExtension = true;
-      updateScript = nix-update-script { };
+      updateScript = passthru.updateScript or (nix-update-script { });
     };
   }
 )
diff --git a/pkgs/development/php-packages/meminfo/default.nix b/pkgs/development/php-packages/meminfo/default.nix
index d7cca10ba328..bee2be6fd614 100644
--- a/pkgs/development/php-packages/meminfo/default.nix
+++ b/pkgs/development/php-packages/meminfo/default.nix
@@ -2,10 +2,11 @@
   buildPecl,
   lib,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
 buildPecl rec {
-  version = "unstable-2022-03-25";
+  version = "1.1.1-unstable-2022-03-25";
   pname = "meminfo";
 
   src = fetchFromGitHub {
@@ -17,6 +18,8 @@ buildPecl rec {
 
   sourceRoot = "${src.name}/extension";
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
   meta = {
     description = "PHP extension to get insight about memory usage";
     homepage = "https://github.com/BitOne/php-meminfo";
