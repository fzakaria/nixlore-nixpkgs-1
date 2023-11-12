From: "Thomas Watson" <twatson52@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] python3Packages.numpy: remove reference to build Python
Date: Sun, 12 Nov 2023 15:31:10 +0000
Message-ID: <267065.patch.4104fe93c076@nixpkgs.nixlore.dev>
In-Reply-To: <267065@nixpkgs.nixlore.dev>
References: <267065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267065/commits/4104fe93c076af4f208362b7c9cd1b9a9f9386e1
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The full path of the build Python intepreter gets stored in
numpy/__config__.py and thus the built wheel. Leaving the reference is
annoying for regular builds but fatal for cross builds.
---
 pkgs/development/python-modules/numpy/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/numpy/default.nix b/pkgs/development/python-modules/numpy/default.nix
index 82ceee47d066..0d26c6ffd4c4 100644
--- a/pkgs/development/python-modules/numpy/default.nix
+++ b/pkgs/development/python-modules/numpy/default.nix
@@ -83,6 +83,10 @@ in buildPythonPackage rec {
     rm numpy/core/tests/test_cython.py
 
     patchShebangs numpy/_build_utils/*.py
+
+    # remove needless reference to full Python path stored in built wheel
+    substituteInPlace numpy/meson.build \
+      --replace 'py.full_path()' "'python'"
   '';
 
   nativeBuildInputs = [
