From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.pycxx: fix postInstall
Date: Tue, 13 May 2025 05:19:39 +0000
Message-ID: <406664.patch.e299db3d3bd5@nixpkgs.nixlore.dev>
In-Reply-To: <406664@nixpkgs.nixlore.dev>
References: <406664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406664/commits/e299db3d3bd562bff4c2024561bde11478d3195c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pycxx/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pycxx/default.nix b/pkgs/development/python-modules/pycxx/default.nix
index a85a556c0bc7..92b04cdda225 100644
--- a/pkgs/development/python-modules/pycxx/default.nix
+++ b/pkgs/development/python-modules/pycxx/default.nix
@@ -25,7 +25,7 @@ buildPythonPackage rec {
 
   postInstall = ''
     mkdir -p $dev/include
-    mv $out/include/${python.libPrefix}*/CXX/ $dev/include/CXX/
+    mv $out/include/${python.libPrefix}*/cxx/ $dev/include/CXX/
     mv $out/CXX $dev/src
     sed -i "s|Src|$dev/src|" $dev/src/cxxextensions.c $dev/src/cxxsupport.cxx
   '';
