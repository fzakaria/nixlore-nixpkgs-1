From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] python3Packages.kiwisolver: get libc++ headers on Darwin from stdenv.cc.libcxx
Date: Fri, 18 Apr 2025 23:16:23 +0000
Message-ID: <399882.patch.6ffc5f556b06@nixpkgs.nixlore.dev>
In-Reply-To: <399882@nixpkgs.nixlore.dev>
References: <399882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399882/commits/6ffc5f556b06594e2355fdc704f7d91ea0e6cd40
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kiwisolver/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/kiwisolver/default.nix b/pkgs/development/python-modules/kiwisolver/default.nix
index 94287aa4f062..5cdc5b463bf2 100644
--- a/pkgs/development/python-modules/kiwisolver/default.nix
+++ b/pkgs/development/python-modules/kiwisolver/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   fetchPypi,
   stdenv,
-  libcxx,
   cppy,
   setuptools-scm,
   pythonOlder,
@@ -21,7 +20,7 @@ buildPythonPackage rec {
     hash = "sha256-I9XwI73Ix+VOtl8Dyl1bsltgHqxNfxoEKIih9FI3mH4=";
   };
 
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-I${lib.getDev libcxx}/include/c++/v1";
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-I${lib.getInclude stdenv.cc.libcxx}/include/c++/v1";
 
   nativeBuildInputs = [ setuptools-scm ];
 
