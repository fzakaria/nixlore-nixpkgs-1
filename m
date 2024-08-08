From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.jaraco-path: mark as broken on darwin
Date: Thu, 08 Aug 2024 21:43:48 +0000
Message-ID: <333311.patch.e857fcd1978c@nixpkgs.nixlore.dev>
In-Reply-To: <333311@nixpkgs.nixlore.dev>
References: <333311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333311/commits/e857fcd1978ca0ede9452252db8fe1b90ba63de2
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jaraco-path/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/jaraco-path/default.nix b/pkgs/development/python-modules/jaraco-path/default.nix
index a492a0448b4f..9dc6c763a2ca 100644
--- a/pkgs/development/python-modules/jaraco-path/default.nix
+++ b/pkgs/development/python-modules/jaraco-path/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   setuptools-scm,
   pytestCheckHook,
+  stdenv,
 }:
 
 buildPythonPackage rec {
@@ -30,5 +31,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/jaraco/jaraco.path";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ dotlambda ];
+    broken = stdenv.isDarwin; # pyobjc is missing
   };
 }
