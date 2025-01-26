From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zipline: refactor environment variables
Date: Sun, 26 Jan 2025 20:08:16 +0000
Message-ID: <377101.patch.8cf9f6255c79@nixpkgs.nixlore.dev>
In-Reply-To: <377101@nixpkgs.nixlore.dev>
References: <377101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377101/commits/8cf9f6255c79e24da707197d764bbbb53cc91cf5
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zi/zipline/package.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/zi/zipline/package.nix b/pkgs/by-name/zi/zipline/package.nix
index 005feae23c28..268f49b55839 100644
--- a/pkgs/by-name/zi/zipline/package.nix
+++ b/pkgs/by-name/zi/zipline/package.nix
@@ -87,18 +87,15 @@ stdenv.mkDerivation (finalAttrs: {
     openssl
   ];
 
-  YARN_ENABLE_TELEMETRY = "0";
-
-  ZIPLINE_DOCKER_BUILD = "true";
+  env = {
+    YARN_ENABLE_TELEMETRY = "0";
+    ZIPLINE_DOCKER_BUILD = "true";
+  } // environment;
 
   configurePhase = ''
     export HOME="$NIX_BUILD_TOP"
     yarn config set enableGlobalCache false
     yarn config set cacheFolder $yarnOfflineCache
-
-    ${lib.concatStringsSep "\n" (
-      lib.mapAttrsToList (name: value: "export ${name}=${lib.escapeShellArg value}") environment
-    )}
   '';
 
   buildPhase = ''
