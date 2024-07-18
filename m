From: "kfollesdal" <kristoffer.follesdal@eviny.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Package.thrift: Fix for python 3.12 support
Date: Thu, 18 Jul 2024 18:53:44 +0000
Message-ID: <328246.patch.96f673e54cf4@nixpkgs.nixlore.dev>
In-Reply-To: <328246@nixpkgs.nixlore.dev>
References: <328246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328246/commits/96f673e54cf4d67fb7f3f605a22924f8bdb6430f
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/thrift/default.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/python-modules/thrift/default.nix b/pkgs/development/python-modules/thrift/default.nix
index 19b685b3f8eb..f76256058aba 100644
--- a/pkgs/development/python-modules/thrift/default.nix
+++ b/pkgs/development/python-modules/thrift/default.nix
@@ -5,6 +5,7 @@
   pythonOlder,
   setuptools,
   six,
+  python,
 }:
 
 buildPythonPackage rec {
@@ -20,6 +21,18 @@ buildPythonPackage rec {
     hash = "sha256-TdZi6t9riuvopBcpUnvWmt9s6qKoaBy+9k0Sc7Po/ro=";
   };
 
+  preBuild = ''
+    # Fix so distutils is available in build prosess.
+    # Function setuptools/_distutils/util.py:byte_compile is used in build prosess
+    # but setuptools distutils import trick/hack is not working in build prosses
+    # and we get ModuleNotfoundError 'No module named 'distutils'
+    # For more explanation see first attempt:
+    # https://github.com/NixOS/nixpkgs/pull/328182
+    DISTUTILS=$(mktemp -d)
+    ln -s ${setuptools}/${python.sitePackages}/setuptools/_distutils "$DISTUTILS/distutils"
+    PYTHONPATH="$PYTHONPATH:$DISTUTILS"
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [ six ];
