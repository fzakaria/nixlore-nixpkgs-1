From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.hoomd-blue: fetch source with fetchFromGitHub
Date: Sun, 25 Aug 2024 01:29:58 +0000
Message-ID: <337140.patch.de15b9a1bd1a@nixpkgs.nixlore.dev>
In-Reply-To: <337140@nixpkgs.nixlore.dev>
References: <337140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337140/commits/de15b9a1bd1a7495eba96ae5a0a085ee55a0395d
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The original source is fetched with `fetchgit` from BitBucket,
with URL https://bitbucket.org/glotzer/hoomd-blue.

According to the homepage https://glotzerlab.engin.umich.edu/hoomd-blue/
the project page is now on GitHub:
https://github.com/glotzerlab/hoomd-blue

Specify fetchSubmodules = true to fetch all Git submodules.
---
 pkgs/development/python-modules/hoomd-blue/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/hoomd-blue/default.nix b/pkgs/development/python-modules/hoomd-blue/default.nix
index 248a2f8cb258..c597a0acfc30 100644
--- a/pkgs/development/python-modules/hoomd-blue/default.nix
+++ b/pkgs/development/python-modules/hoomd-blue/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchgit,
+  fetchFromGitHub,
   cmake,
   pkgconfig,
   python,
@@ -24,10 +24,12 @@ buildPythonPackage rec {
   pname = "hoomd-blue";
   pyproject = false; # Built with cmake
 
-  src = fetchgit {
-    url = "https://bitbucket.org/glotzer/hoomd-blue";
+  src = fetchFromGitHub {
+    owner = "glotzerlab";
+    repo = "hoomd-blue";
     rev = "v${version}";
-    sha256 = "0in49f1dvah33nl5n2qqbssfynb31pw1ds07j8ziryk9w252j1al";
+    fetchSubmodules = true;
+    hash = "sha256-VAUpiuBp+hw/kgfoFvgNY1nvtF4YC1uoHQOq3YJLxEY=";
   };
 
   passthru = {
