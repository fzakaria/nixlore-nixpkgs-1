From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pycxx: use standard include dir name
Date: Thu, 15 May 2025 15:35:23 +0000
Message-ID: <407387.patch.aa3017913cc3@nixpkgs.nixlore.dev>
In-Reply-To: <407387@nixpkgs.nixlore.dev>
References: <407387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407387/commits/aa3017913cc3804666b2125a966b3f5e17fe28e7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pycxx/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pycxx/default.nix b/pkgs/development/python-modules/pycxx/default.nix
index 92b04cdda225..57e6e2afce02 100644
--- a/pkgs/development/python-modules/pycxx/default.nix
+++ b/pkgs/development/python-modules/pycxx/default.nix
@@ -25,7 +25,8 @@ buildPythonPackage rec {
 
   postInstall = ''
     mkdir -p $dev/include
-    mv $out/include/${python.libPrefix}*/cxx/ $dev/include/CXX/
+    mv $out/include/${python.libPrefix}*/* $dev/include
+    ln -s $dev/include/cxx $dev/include/CXX # pysvn compat
     mv $out/CXX $dev/src
     sed -i "s|Src|$dev/src|" $dev/src/cxxextensions.c $dev/src/cxxsupport.cxx
   '';
