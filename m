From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xjobs: 20200726 -> 20250209
Date: Fri, 06 Jun 2025 01:30:36 +0000
Message-ID: <414389.patch.dfcfc6c1c0e3@nixpkgs.nixlore.dev>
In-Reply-To: <414389@nixpkgs.nixlore.dev>
References: <414389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414389/commits/dfcfc6c1c0e3515994221619f23008c21fd98e65
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xj/xjobs/package.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/xj/xjobs/package.nix b/pkgs/by-name/xj/xjobs/package.nix
index d8882321ea9e..a86476ef280e 100644
--- a/pkgs/by-name/xj/xjobs/package.nix
+++ b/pkgs/by-name/xj/xjobs/package.nix
@@ -8,15 +8,20 @@
   which,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "xjobs";
-  version = "20200726";
+  version = "20250209";
 
   src = fetchurl {
-    url = "mirror://sourceforge//xjobs/files/xjobs-${version}.tgz";
-    sha256 = "0ay6gn43pnm7r1jamwgpycl67bjg5n87ncl27jb01w2x6x70z0i3";
+    url = "mirror://sourceforge//xjobs/files/xjobs-${finalAttrs.version}.tgz";
+    hash = "sha256-I7Vu7NunJEE4ioLap+GPnqIG2jfzSx6Wj2dOQmb9vuk=";
   };
 
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace jobctrl.c \
+      --replace-fail "#include <stdio.h>" $'#include <stdio.h>\n#include <signal.h>'
+  '';
+
   nativeBuildInputs = [
     flex
     installShellFiles
@@ -69,4 +74,4 @@ stdenv.mkDerivation rec {
     '';
     mainProgram = "xjobs";
   };
-}
+})
