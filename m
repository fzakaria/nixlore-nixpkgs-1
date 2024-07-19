From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.pysvn: 1.9.20 -> 1.9.22
Date: Fri, 19 Jul 2024 13:49:33 +0000
Message-ID: <328439.patch.16e804116021@nixpkgs.nixlore.dev>
In-Reply-To: <328439@nixpkgs.nixlore.dev>
References: <328439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328439/commits/16e804116021c8b114f1ee93db3129d4328a531d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysvn/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pysvn/default.nix b/pkgs/development/python-modules/pysvn/default.nix
index e34c07ba0e94..53b57ee57d9f 100644
--- a/pkgs/development/python-modules/pysvn/default.nix
+++ b/pkgs/development/python-modules/pysvn/default.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   buildPythonPackage,
+  pythonAtLeast,
   fetchurl,
   isPy3k,
   python,
@@ -11,8 +12,8 @@
   e2fsprogs,
   expat,
   gcc,
-  glibcLocales,
   neon,
+  glibcLocales,
   openssl,
   pycxx,
   subversion,
@@ -20,12 +21,12 @@
 
 buildPythonPackage rec {
   pname = "pysvn";
-  version = "1.9.20";
+  version = "1.9.22";
   format = "other";
 
   src = fetchurl {
     url = "mirror://sourceforge/project/pysvn/pysvn/V${version}/pysvn-${version}.tar.gz";
-    hash = "sha256-LbAz+KjEY3nkSJAzJNwlnSRYoWr4i1ITRUPV3ZBH7cc=";
+    hash = "sha256-KfLg9tuuKpXxJoniD002kDXGCTwOZ9jurCoPrWMRo7g=";
   };
 
   patches = [ ./replace-python-first.patch ];
@@ -61,7 +62,7 @@ buildPythonPackage rec {
 
     # It is not only shebangs, some tests also write scripts dynamically
     # so it is easier to simply search and replace
-    sed -i "s|/bin/bash|${bash}/bin/bash|" ../Tests/test-*.sh
+    sed -i "s|/bin/bash|${lib.getExe bash}|" ../Tests/test-*.sh
     make -C ../Tests
 
     runHook postCheck
