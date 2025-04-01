From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] fim: use replaceVars instead of substituteAll
Date: Tue, 01 Apr 2025 20:24:31 +0000
Message-ID: <395275.patch.2b7b39cdd613@nixpkgs.nixlore.dev>
In-Reply-To: <395275@nixpkgs.nixlore.dev>
References: <395275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395275/commits/2b7b39cdd6134cb86b67062f0280d1fcf05f3f9d
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fim/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fi/fim/package.nix b/pkgs/by-name/fi/fim/package.nix
index 3a452fac4bda..d31448da9c88 100644
--- a/pkgs/by-name/fi/fim/package.nix
+++ b/pkgs/by-name/fi/fim/package.nix
@@ -4,7 +4,7 @@
   autoconf,
   automake,
   pkg-config,
-  substituteAll,
+  replaceVars,
   lib,
   perl,
   flex,
@@ -41,9 +41,11 @@ stdenv.mkDerivation rec {
 
   patches = [
     # build tools with a build compiler
-    (substituteAll {
-      src = ./native-tools.patch;
+    (replaceVars ./native-tools.patch {
       cc_for_build = lib.getExe buildPackages.stdenv.cc;
+      # patch context
+      FIM_WANT_CUSTOM_HARDCODED_CONSOLEFONT_TRUE = null;
+      HAVE_RUNNABLE_TESTS_TRUE = null;
     })
   ];
 
