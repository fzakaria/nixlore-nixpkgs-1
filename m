From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] hunspell: add updateScript
Date: Wed, 12 Jun 2024 04:42:25 +0000
Message-ID: <319218.patch.0e57ff44a765@nixpkgs.nixlore.dev>
In-Reply-To: <319218@nixpkgs.nixlore.dev>
References: <319218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319218/commits/0e57ff44a765a22e0462ed84b761cadca3d6101f
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
