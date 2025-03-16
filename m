From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_python3Packages.pylzma:_fix_build,_initialization_o?= =?utf-8?q?f_=E2=80=98long_int=E2=80=99_from_=E2=80=98void_*=E2=80=99?=
Date: Sun, 16 Mar 2025 20:18:46 +0000
Message-ID: <390480.patch.f8fcd2132cb1@nixpkgs.nixlore.dev>
In-Reply-To: <390480@nixpkgs.nixlore.dev>
References: <390480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390480/commits/f8fcd2132cb1a84165eb2a054c54dffa7ab18b22
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylzma/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/pylzma/default.nix b/pkgs/development/python-modules/pylzma/default.nix
index bd0ba29d90d1..6449d2a006b8 100644
--- a/pkgs/development/python-modules/pylzma/default.nix
+++ b/pkgs/development/python-modules/pylzma/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  fetchpatch,
 }:
 
 buildPythonPackage rec {
@@ -17,6 +18,14 @@ buildPythonPackage rec {
     sha256 = "074anvhyjgsv2iby2ql1ixfvjgmhnvcwjbdz8gk70xzkzcm1fx5q";
   };
 
+  patches = [
+    # https://github.com/fancycode/pylzma/pull/82/
+    (fetchpatch {
+      url = "https://github.com/fancycode/pylzma/commit/2fe0a4ed0588fd572931da4be10ad955636afde4.patch";
+      hash = "sha256-sWdMAmOPVTDnxNTjzPlqQYxqnjmRpK+OqwWF6jpXvIw=";
+    })
+  ];
+
   pythonImportsCheck = [ "pylzma" ];
 
   meta = with lib; {
