From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.pillow-heif: disable test on darwin
Date: Fri, 10 Nov 2023 11:17:53 +0000
Message-ID: <266647.patch.84d2bcfd495c@nixpkgs.nixlore.dev>
In-Reply-To: <266647@nixpkgs.nixlore.dev>
References: <266647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266647/commits/84d2bcfd495cc62b008146f70c521a90f585585a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream in response to an issue created a test, that would crash opencv
somewhere in x265, but that crash does not happen on nixpkgs.
---
 pkgs/development/python-modules/pillow-heif/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/pillow-heif/default.nix b/pkgs/development/python-modules/pillow-heif/default.nix
index 6edc041ed481..37b8bc8ade66 100644
--- a/pkgs/development/python-modules/pillow-heif/default.nix
+++ b/pkgs/development/python-modules/pillow-heif/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
+, stdenv
 
 # build-system
 , cmake
@@ -63,6 +64,12 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  disabledTests = lib.optional (stdenv.isDarwin) [
+    # does not crash on darwin for us
+    # https://github.com/bigcat88/pillow_heif/issues/89
+    "test_opencv_crash"
+  ];
+
   meta = {
     changelog = "https://github.com/bigcat88/pillow_heif/releases/tag/v${version}";
     description = "Python library for working with HEIF images and plugin for Pillow";
