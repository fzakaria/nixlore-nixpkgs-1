From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.meinheld: fix build with GCC
Date: Sun, 12 Jan 2025 05:15:27 +0000
Message-ID: <373119.patch.8d0d701fe3fd@nixpkgs.nixlore.dev>
In-Reply-To: <373119@nixpkgs.nixlore.dev>
References: <373119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373119/commits/8d0d701fe3fd980bd8a540db32ea017fd41cdf3c
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/meinheld/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/meinheld/default.nix b/pkgs/development/python-modules/meinheld/default.nix
index f29125287d7a..376a59b9a493 100644
--- a/pkgs/development/python-modules/meinheld/default.nix
+++ b/pkgs/development/python-modules/meinheld/default.nix
@@ -1,5 +1,7 @@
 {
   lib,
+  stdenv,
+  pythonAtLeast,
   fetchPypi,
   buildPythonPackage,
   greenlet,
@@ -10,6 +12,8 @@ buildPythonPackage rec {
   version = "1.0.2";
   format = "setuptools";
 
+  disabled = pythonAtLeast "3.13";
+
   src = fetchPypi {
     inherit pname version;
     sha256 = "008c76937ac2117cc69e032dc69cea9f85fc605de9bac1417f447c41c16a56d6";
@@ -21,6 +25,8 @@ buildPythonPackage rec {
     substituteInPlace setup.py --replace "greenlet>=0.4.5,<0.5" "greenlet>=0.4.5"
   '';
 
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isGNU "-Wno-error=implicit-function-declaration";
+
   propagatedBuildInputs = [ greenlet ];
 
   # No tests
