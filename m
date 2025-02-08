From: "Keith Pine" <keith.pine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.gphoto2: fix build
Date: Sat, 08 Feb 2025 21:31:06 +0000
Message-ID: <380469.patch.0f1809a1023a@nixpkgs.nixlore.dev>
In-Reply-To: <380469@nixpkgs.nixlore.dev>
References: <380469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380469/commits/0f1809a1023ac814bdc4e69ddd5ca4b737bb04a4
X-GitHub-Login: kpine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove a patch that is now upstream.
---
 pkgs/development/python-modules/gphoto2/default.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/development/python-modules/gphoto2/default.nix b/pkgs/development/python-modules/gphoto2/default.nix
index 5cf5e39b45bb..67da4bd44503 100644
--- a/pkgs/development/python-modules/gphoto2/default.nix
+++ b/pkgs/development/python-modules/gphoto2/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   fetchPypi,
-  fetchpatch,
   buildPythonPackage,
   pkg-config,
   libgphoto2,
@@ -19,13 +18,6 @@ buildPythonPackage rec {
     hash = "sha256-Jgh7ff+iUaeNQtBsXw2Jm+2gj1ctvrY3oahGrbxx3uE=";
   };
 
-  # only convert first 2 values from setuptools_version to ints to avoid
-  # parse errors if last value is a string.
-  patches = fetchpatch {
-    url = "https://github.com/jim-easterbrook/python-gphoto2/commit/d388971b63fea831eb986d2212d4828c6c553235.patch";
-    hash = "sha256-EXtXlhBx2jCKtMl7HmN87liqiHVAFSeXr11y830AlpY=";
-  };
-
   nativeBuildInputs = [
     pkg-config
     setuptools
