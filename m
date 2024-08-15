From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pwntools: adopt pypa build
Date: Thu, 15 Aug 2024 21:38:34 +0000
Message-ID: <334965.patch.4ffaf69204fc@nixpkgs.nixlore.dev>
In-Reply-To: <334965@nixpkgs.nixlore.dev>
References: <334965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334965/commits/4ffaf69204fc6d05bc15ce679a472280d4b6e218
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pwntools/default.nix       | 43 +++++++++++--------
 1 file changed, 26 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/pwntools/default.nix b/pkgs/development/python-modules/pwntools/default.nix
index f3f03d407c20..8f3b7fc44043 100644
--- a/pkgs/development/python-modules/pwntools/default.nix
+++ b/pkgs/development/python-modules/pwntools/default.nix
@@ -4,24 +4,27 @@
   buildPythonPackage,
   debugger,
   fetchPypi,
-  mako,
-  packaging,
-  pysocks,
-  pygments,
-  ropgadget,
   capstone,
   colored-traceback,
+  intervaltree,
+  mako,
+  packaging,
   paramiko,
-  pip,
   psutil,
   pyelftools,
+  pygments,
   pyserial,
+  pysocks,
   python-dateutil,
   requests,
+  ropgadget,
   rpyc,
-  tox,
+  setuptools,
+  six,
+  sortedcontainers,
   unicorn,
-  intervaltree,
+  unix-ar,
+  zstandard,
   installShellFiles,
 }:
 
@@ -31,7 +34,7 @@ in
 buildPythonPackage rec {
   pname = "pwntools";
   version = "4.13.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
@@ -46,25 +49,31 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [ installShellFiles ];
 
+  build-system = [ setuptools ];
+
+  pythonRemoveDeps = [ "pip" ];
+
   propagatedBuildInputs = [
-    mako
-    packaging
-    pysocks
-    pygments
-    ropgadget
     capstone
     colored-traceback
+    intervaltree
+    mako
+    packaging
     paramiko
-    pip
     psutil
     pyelftools
+    pygments
     pyserial
+    pysocks
     python-dateutil
     requests
+    ropgadget
     rpyc
-    tox
+    six
+    sortedcontainers
     unicorn
-    intervaltree
+    unix-ar
+    zstandard
   ];
 
   doCheck = false; # no setuptools tests for the package
