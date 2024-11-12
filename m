From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.wirerope: 0.4.7 -> 0.4.8
Date: Tue, 12 Nov 2024 01:11:49 +0000
Message-ID: <355316.patch.adb623034223@nixpkgs.nixlore.dev>
In-Reply-To: <355316@nixpkgs.nixlore.dev>
References: <355316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355316/commits/adb6230342231c88207d9d85da90e25c82adde0f
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/youknowone/wirerope/compare/0.4.7...0.4.8

Changelog: https://github.com/youknowone/wirerope/releases/tag/0.4.8
---
 pkgs/development/python-modules/wirerope/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wirerope/default.nix b/pkgs/development/python-modules/wirerope/default.nix
index d63f70905372..67976f7329fd 100644
--- a/pkgs/development/python-modules/wirerope/default.nix
+++ b/pkgs/development/python-modules/wirerope/default.nix
@@ -4,20 +4,21 @@
   fetchFromGitHub,
   setuptools,
   six,
+  nix-update-script,
   pytestCheckHook,
   pytest-cov-stub,
 }:
 
 buildPythonPackage rec {
   pname = "wirerope";
-  version = "0.4.7";
+  version = "0.4.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "youknowone";
     repo = "wirerope";
     rev = version;
-    hash = "sha256-Xi6I/TXttjCregknmZUhV5GAiNR/HmEi4wCZiCmp0DQ=";
+    hash = "sha256-Qb0gTCtVWdvZnwS6+PHoBr0syHtpfRI8ugh7zO7k9rk=";
   };
 
   build-system = [ setuptools ];
@@ -31,6 +32,8 @@ buildPythonPackage rec {
     pytest-cov-stub
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "Wrappers for class callables";
     homepage = "https://github.com/youknowone/wirerope";
