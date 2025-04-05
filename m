From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boost: drop all --without flags as their are not compatible
Date: Sat, 05 Apr 2025 02:23:58 +0000
Message-ID: <396184.patch.a9d8a6b73197@nixpkgs.nixlore.dev>
In-Reply-To: <396184@nixpkgs.nixlore.dev>
References: <396184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396184/commits/a9d8a6b731979c9da5e20335076d8b663b3303c4
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Running phase: buildPhase
> error: both --with-<library> and --without-<library> specified
---
 pkgs/development/libraries/boost/generic.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
index f5530b1545d6..617df9d6be89 100644
--- a/pkgs/development/libraries/boost/generic.nix
+++ b/pkgs/development/libraries/boost/generic.nix
@@ -148,7 +148,6 @@ let
     ++ lib.optional (link != "static") "runtime-link=${runtime-link}"
     ++ lib.optional (variant == "release") "debug-symbols=off"
     ++ lib.optional (toolset != null) "toolset=${toolset}"
-    ++ lib.optional (!enablePython) "--without-python"
     ++ lib.optional needUserConfig "--user-config=user-config.jam"
     ++ lib.optional (stdenv.buildPlatform.isDarwin && stdenv.hostPlatform.isLinux) "pch=off"
     ++ lib.optionals stdenv.hostPlatform.isMinGW [
@@ -365,7 +364,7 @@ stdenv.mkDerivation {
       "--with-bjam=b2" # prevent bootstrapping b2 in configurePhase
     ]
     ++ lib.optional (toolset != null) "--with-toolset=${toolset}"
-    ++ [ (if enableIcu then "--with-icu=${icu.dev}" else "--without-icu") ];
+    ++ [ (lib.optionalString enableIcu "--with-icu=${icu.dev}") ];
 
   buildPhase = ''
     runHook preBuild
