From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] hunspell: add updateScript
Date: Sat, 15 Mar 2025 22:52:55 +0000
Message-ID: <390242.patch.1c6e8dd14bd1@nixpkgs.nixlore.dev>
In-Reply-To: <390242@nixpkgs.nixlore.dev>
References: <390242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390242/commits/1c6e8dd14bd1abb9e3ed663d207b259ce1212514
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0e57ff44a765a22e0462ed84b761cadca3d6101f)
---
 pkgs/development/libraries/hunspell/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/hunspell/default.nix b/pkgs/development/libraries/hunspell/default.nix
index 004db544daa4..5b6a5c513c4a 100644
--- a/pkgs/development/libraries/hunspell/default.nix
+++ b/pkgs/development/libraries/hunspell/default.nix
@@ -4,6 +4,7 @@
   autoreconfHook,
   fetchFromGitHub,
   ncurses,
+  nix-update-script,
   readline,
   testers,
   validatePkgConfig,
@@ -59,6 +60,8 @@ stdenv.mkDerivation (finalAttrs: {
       pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
       version = testers.testVersion { package = finalAttrs.finalPackage; };
     };
+
+    updateScript = nix-update-script { };
   };
 
   meta = {
