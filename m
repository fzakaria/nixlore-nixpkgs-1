From: "kfollesdal" <kristoffer.follesdal@eviny.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.setuptools: Add distutils to site-packages
Date: Fri, 19 Jul 2024 11:42:14 +0000
Message-ID: <328415.patch.9d8c7ef4fd0d@nixpkgs.nixlore.dev>
In-Reply-To: <328415@nixpkgs.nixlore.dev>
References: <328415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328415/commits/9d8c7ef4fd0d7a9582827c1dffb0ac80c4a7a6ed
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

setuptools have a trick/hack that make distutils avaliable for import.
This do not work in nix build phase. This commit fix this.
---
 pkgs/development/python-modules/setuptools/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/setuptools/default.nix b/pkgs/development/python-modules/setuptools/default.nix
index 3bc6b0f9a6b1..964848cc128c 100644
--- a/pkgs/development/python-modules/setuptools/default.nix
+++ b/pkgs/development/python-modules/setuptools/default.nix
@@ -30,6 +30,14 @@ buildPythonPackage rec {
     export SETUPTOOLS_INSTALL_WINDOWS_SPECIFIC_FILES=0
   '';
 
+  postInstall = ''
+    # setuptools provides backward compatibility for distutils with a trick/hack
+    # that makes it importable/available. However, this does not work in nixpkgs.
+    # Solve this by symlinking distutils into site-packages to make setuptools
+    # behave as expected.
+    ln -s $out/${python.sitePackages}/setuptools/_distutils  $out/${python.sitePackages}/distutils
+  '';
+
   # Requires pytest, causing infinite recursion.
   doCheck = false;
 
