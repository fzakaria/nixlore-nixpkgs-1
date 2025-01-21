From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages.libc: fix infinite recursion
Date: Tue, 21 Jan 2025 04:28:32 +0000
Message-ID: <375330.c2603632240@nixpkgs.nixlore.dev>
In-Reply-To: <375330@nixpkgs.nixlore.dev>
References: <375330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375330#issuecomment-2603632240
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR + #365057 and this patch applied has the effect of fixing the problem:
```diff
diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index f6022fb2258a..96babb27e2b1 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -99,7 +99,7 @@ let
       setOutputFlags = false;
       separateDebugInfo =
         # Using "cc.isClang" causes infinite recursion.
-        !stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.cc != "clang" && stdenv.cc.isGNU;
+        !stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.cc != "clang" && stdenv.hostPlatform.cc != "gcc";
 
       nativeBuildInputs =
         lib.optional (!stdenv.hostPlatform.isWindows) makeBinaryWrapper
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e8d96d53214a..e429b6730338 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9051,18 +9051,18 @@ with pkgs;
   glibcLocales =
     if stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isGnu
     then callPackage ../development/libraries/glibc/locales.nix {
-      stdenv = if (!stdenv.cc.isGNU) then
+      stdenv = if (stdenv.hostPlatform.cc != "gcc") then
         gccStdenv
       else stdenv;
-      withLinuxHeaders = !stdenv.cc.isGNU;
+      withLinuxHeaders = stdenv.hostPlatform.cc != "gcc";
     } else null;
   glibcLocalesUtf8 =
     if stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isGnu
     then callPackage ../development/libraries/glibc/locales.nix {
-      stdenv = if (!stdenv.cc.isGNU) then
+      stdenv = if (stdenv.hostPlatform.cc != "gcc") then
         gccStdenv
       else stdenv;
-      withLinuxHeaders = !stdenv.cc.isGNU;
+      withLinuxHeaders = stdenv.hostPlatform.cc != "gcc";
       allLocales = false;
     } else null;
```
