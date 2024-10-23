From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] python311Packages.pyeclib: 1.6.1 -> 1.6.2
Date: Wed, 23 Oct 2024 19:36:52 +0000
Message-ID: <350764.patch.cb45976be12c@nixpkgs.nixlore.dev>
In-Reply-To: <350764@nixpkgs.nixlore.dev>
References: <350764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350764/commits/cb45976be12cb83620c0bdf1d0db9fbae9f183ab
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/openstack/pyeclib/compare/1.6.1...1.6.2
---
 pkgs/development/python-modules/pyeclib/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pyeclib/default.nix b/pkgs/development/python-modules/pyeclib/default.nix
index d1fec7764784..9cad362d2243 100644
--- a/pkgs/development/python-modules/pyeclib/default.nix
+++ b/pkgs/development/python-modules/pyeclib/default.nix
@@ -12,21 +12,17 @@
 
 buildPythonPackage rec {
   pname = "pyeclib";
-  version = "1.6.1";
+  version = "1.6.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openstack";
     repo = "pyeclib";
     rev = "refs/tags/${version}";
-    hash = "sha256-pa3majZ68+DQGtgGCpZVRshof+w9jvpxreo4dkckLXk=";
+    hash = "sha256-LZQNJU7QEoHo+RWvHnQkNxBg6t322u/c3PyBhy1eVZc=";
   };
 
   postPatch = ''
-    # patch dlopen call
-    substituteInPlace src/c/pyeclib_c/pyeclib_c.c \
-      --replace-fail "liberasurecode.so" "${liberasurecode}/lib/liberasurecode.so"
-
     # python's platform.platform() doesn't return "Darwin" (anymore?)
     substituteInPlace setup.py \
       --replace-fail '"Darwin"' '"macOS"'
