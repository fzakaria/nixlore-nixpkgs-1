From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valgrind: don't use FreeBSD kernel version, use libc version
Date: Wed, 05 Mar 2025 20:15:53 +0000
Message-ID: <387383.patch.b89159ade174@nixpkgs.nixlore.dev>
In-Reply-To: <387383@nixpkgs.nixlore.dev>
References: <387383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387383/commits/b89159ade174df792dbfb705fc869f3389e86304
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/analysis/valgrind/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/tools/analysis/valgrind/default.nix b/pkgs/development/tools/analysis/valgrind/default.nix
index c2ceec732117..642d4d25ae37 100644
--- a/pkgs/development/tools/analysis/valgrind/default.nix
+++ b/pkgs/development/tools/analysis/valgrind/default.nix
@@ -49,8 +49,7 @@ stdenv.mkDerivation rec {
   separateDebugInfo = stdenv.hostPlatform.isLinux;
 
   preConfigure = lib.optionalString stdenv.hostPlatform.isFreeBSD ''
-    substituteInPlace configure --replace '`uname -r`' \
-        ${toString stdenv.hostPlatform.parsed.kernel.version}.0-
+    substituteInPlace configure --replace-fail '`uname -r`' ${stdenv.cc.libc.version}-
   '' + lib.optionalString stdenv.hostPlatform.isDarwin (
     let OSRELEASE = ''
       $(awk -F '"' '/#define OSRELEASE/{ print $2 }' \
