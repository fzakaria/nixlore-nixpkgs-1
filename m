From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qutebrowser: cleanup
Date: Mon, 06 Nov 2023 00:43:06 +0000
Message-ID: <265757.patch.2c6991d11948@nixpkgs.nixlore.dev>
In-Reply-To: <265757@nixpkgs.nixlore.dev>
References: <265757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265757/commits/2c6991d11948fccf536d56cfd915899e53808d37
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/qutebrowser/default.nix             | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/browsers/qutebrowser/default.nix b/pkgs/applications/networking/browsers/qutebrowser/default.nix
index 14d6edcda4f1..9c56894a2f97 100644
--- a/pkgs/applications/networking/browsers/qutebrowser/default.nix
+++ b/pkgs/applications/networking/browsers/qutebrowser/default.nix
@@ -12,7 +12,6 @@
 , widevine-cdm
 , enableVulkan ? stdenv.isLinux
 , vulkan-loader
-, buildPackages
 }:
 
 let
@@ -56,10 +55,7 @@ python3.pkgs.buildPythonApplication {
     # scripts and userscripts libs
     tldextract beautifulsoup4
     readability-lxml pykeepass
-  ] ++ lib.optionals ((builtins.tryEval stem.outPath).success) [
-    # error: stem-1.8.2 not supported for interpreter python3.11
     stem
-  ] ++ [
     pynacl
     # extensive ad blocking
     adblock
@@ -86,7 +82,7 @@ python3.pkgs.buildPythonApplication {
     runHook preInstall
 
     make -f misc/Makefile \
-      PYTHON=${buildPackages.python3}/bin/python3 \
+      PYTHON=${python3.pythonOnBuildForHost.interpreter} \
       PREFIX=. \
       DESTDIR="$out" \
       DATAROOTDIR=/share \
