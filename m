From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.laspy: Add fast lazrs backend
Date: Wed, 09 Jul 2025 00:55:39 +0000
Message-ID: <423671.patch.08160185c29d@nixpkgs.nixlore.dev>
In-Reply-To: <423671@nixpkgs.nixlore.dev>
References: <423671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423671/commits/08160185c29d6e9864541be26655ea40a223cd4f
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Requires laspy >= 2.6.0 due to this fix:
https://github.com/laspy/laspy/commit/036c37e9e16e912c296147d20ecd6c638d7bac78

Older versions error:

    laspy.errors.LaspyException: Could not initialize a laz backend: LasZipAppender.__new__() missing 1 required positional argument: 'point_count'
---
 pkgs/development/python-modules/laspy/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/laspy/default.nix b/pkgs/development/python-modules/laspy/default.nix
index 44f1978bcc6e..07211a842228 100644
--- a/pkgs/development/python-modules/laspy/default.nix
+++ b/pkgs/development/python-modules/laspy/default.nix
@@ -4,6 +4,7 @@
   fetchPypi,
   numpy,
   laszip,
+  lazrs,
   setuptools,
   pytestCheckHook,
   pythonOlder,
@@ -26,13 +27,17 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     numpy
     laszip
+    lazrs # much faster laz reading, see https://laspy.readthedocs.io/en/latest/installation.html#laz-support
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [
     "laspy"
+    # `laspy` supports multiple backends and detects them dynamically.
+    # We check their importability to make sure they are all working.
     "laszip"
+    "lazrs"
   ];
 
   meta = with lib; {
