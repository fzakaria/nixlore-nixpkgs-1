From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.isbnlib: propagate setuptools
Date: Mon, 03 Mar 2025 01:47:25 +0000
Message-ID: <386550.patch.5ca1ebd85cb9@nixpkgs.nixlore.dev>
In-Reply-To: <386550@nixpkgs.nixlore.dev>
References: <386550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386550/commits/5ca1ebd85cb997cdeafac2cdc5ec3ae57210f869
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes https://hydra.nixos.org/build/291230059
---
 pkgs/development/python-modules/isbnlib/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/isbnlib/default.nix b/pkgs/development/python-modules/isbnlib/default.nix
index 627bdeadfc1e..0cf69fbd7660 100644
--- a/pkgs/development/python-modules/isbnlib/default.nix
+++ b/pkgs/development/python-modules/isbnlib/default.nix
@@ -21,6 +21,10 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
+  dependencies = [
+    setuptools # needed for 'pkg_resources'
+  ];
+
   nativeCheckInputs = [
     pytestCheckHook
     pytest-cov-stub
