From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] python313Packages.parameterized: fix tests
Date: Fri, 08 Nov 2024 22:48:21 +0000
Message-ID: <354627.patch.d390c9ee82ce@nixpkgs.nixlore.dev>
In-Reply-To: <354627@nixpkgs.nixlore.dev>
References: <354627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354627/commits/d390c9ee82cececccfee9f914e05eb83c80b0ebb
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kudos to the Gentoo folks for the patch.
---
 .../development/python-modules/parameterized/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/parameterized/default.nix b/pkgs/development/python-modules/parameterized/default.nix
index 8af2b491701d..0379d5c7cb0d 100644
--- a/pkgs/development/python-modules/parameterized/default.nix
+++ b/pkgs/development/python-modules/parameterized/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  fetchpatch2,
   mock,
   pytestCheckHook,
   pythonOlder,
@@ -20,6 +21,14 @@ buildPythonPackage rec {
     hash = "sha256-f8kFJyzvpPNkwaNCnLvpwPmLeTmI77W/kKrIDwjbCbE=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      name = "parameterized-docstring-3.13-compat.patch";
+      url = "https://gitweb.gentoo.org/repo/gentoo.git/plain/dev-python/parameterized/files/parameterized-0.9.0-py313-test.patch";
+      hash = "sha256-tWcN0eRC0oRHrOaa/cctXLhi1WapDKvxO36e6gU6UIk=";
+    })
+  ];
+
   postPatch = ''
     # broken with pytest 7 and python 3.12
     # https://github.com/wolever/parameterized/issues/167
