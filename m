From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.mastodon-py: 1.8.1 -> unstable-2023-06-24 (fixes build)
Date: Tue, 31 Oct 2023 07:12:57 +0000
Message-ID: <264528.patch.27374621c420@nixpkgs.nixlore.dev>
In-Reply-To: <264528@nixpkgs.nixlore.dev>
References: <264528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264528/commits/27374621c42036bfef1fb1de461a12b6eaae2c9f
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests on current version breaks. Checking the git log shows that there CI have been broken for a long time. Now it seems stable again
---
 .../python-modules/mastodon-py/default.nix      | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/mastodon-py/default.nix b/pkgs/development/python-modules/mastodon-py/default.nix
index 64f7ac67fa05..59119e0b8a97 100644
--- a/pkgs/development/python-modules/mastodon-py/default.nix
+++ b/pkgs/development/python-modules/mastodon-py/default.nix
@@ -14,25 +14,24 @@
 , pytest-mock
 , pytest-vcr
 , requests-mock
+, setuptools
+, pytest-cov
 }:
 
 buildPythonPackage rec {
   pname = "mastodon-py";
-  version = "1.8.1";
+  # tests are broken on last release, check after next release (> 1.8.1)
+  version = "unstable-2023-06-24";
 
-  format = "setuptools";
+  format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "halcy";
     repo = "Mastodon.py";
-    rev = "refs/tags/${version}";
-    hash = "sha256-r0AAUjd2MBfZANEpyztMNyaQTlGWvWoUVjJNO1eL218=";
+    rev = "cd86887d88bbc07de462d1e00a8fbc3d956c0151";
+    hash = "sha256-rJocFvtBPrSSny3lwENuRsQdAzi3u8b+SfDNGloniWI=";
   };
 
-  postPatch = ''
-    sed -i '/^addopts/d' setup.cfg
-  '';
-
   propagatedBuildInputs = [
     blurhash
     cryptography
@@ -49,7 +48,9 @@ buildPythonPackage rec {
     pytestCheckHook
     pytest-mock
     pytest-vcr
+    pytest-cov
     requests-mock
+    setuptools
   ];
 
   pythonImportsCheck = [ "mastodon" ];
