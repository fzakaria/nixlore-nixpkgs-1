From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pysvn: 1.9.22 -> 1.9.23
Date: Sun, 08 Dec 2024 05:38:38 +0000
Message-ID: <363066.patch.87860d17da95@nixpkgs.nixlore.dev>
In-Reply-To: <363066@nixpkgs.nixlore.dev>
References: <363066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363066/commits/87860d17da952823be00a2176172fc5d43c46d85
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pysvn/default.nix          | 30 +++++--------------
 pkgs/top-level/python-packages.nix            |  2 +-
 2 files changed, 9 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/python-modules/pysvn/default.nix b/pkgs/development/python-modules/pysvn/default.nix
index 24c75bf05e81..da2930e54190 100644
--- a/pkgs/development/python-modules/pysvn/default.nix
+++ b/pkgs/development/python-modules/pysvn/default.nix
@@ -7,40 +7,28 @@
   apr,
   aprutil,
   bash,
-  e2fsprogs,
-  expat,
   gcc,
-  neon,
-  glibcLocales,
-  openssl,
   pycxx,
   subversion,
 }:
 
 buildPythonPackage rec {
   pname = "pysvn";
-  version = "1.9.22";
-  format = "other";
+  version = "1.9.23";
+  pyproject = false;
 
   src = fetchurl {
     url = "mirror://sourceforge/project/pysvn/pysvn/V${version}/pysvn-${version}.tar.gz";
-    hash = "sha256-KfLg9tuuKpXxJoniD002kDXGCTwOZ9jurCoPrWMRo7g=";
+    hash = "sha256-ABru1nng1RaYfZwe0Z0NxE90rU/J2h/BhzUnvgrasCk=";
   };
 
   patches = [ ./replace-python-first.patch ];
 
-  buildInputs =
-    [
-      bash
-      subversion
-      apr
-      aprutil
-      expat
-      neon
-      openssl
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [ e2fsprogs ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [ gcc ];
+  buildInputs = [
+    subversion
+    apr
+    aprutil
+  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ gcc ];
 
   preConfigure = ''
     cd Source
@@ -56,8 +44,6 @@ buildPythonPackage rec {
       --svn-bin-dir=${subversion.out}/bin
   '';
 
-  nativeCheckInputs = [ glibcLocales ];
-
   checkPhase = ''
     runHook preCheck
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3520aaec7e9a..c4dfc8a1c4c7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12615,7 +12615,7 @@ self: super: with self; {
   pysvg-py3 = callPackage ../development/python-modules/pysvg-py3 { };
 
   pysvn = callPackage ../development/python-modules/pysvn {
-    inherit (pkgs) bash subversion apr aprutil expat neon openssl;
+    inherit (pkgs) bash subversion apr aprutil;
   };
 
   pyswitchbee = callPackage ../development/python-modules/pyswitchbee { };
