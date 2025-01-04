From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.scipy: 1.14.1 -> 1.15.0
Date: Sat, 04 Jan 2025 17:54:20 +0000
Message-ID: <370923.patch.80b2f9f1bbff@nixpkgs.nixlore.dev>
In-Reply-To: <370923@nixpkgs.nixlore.dev>
References: <370923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370923/commits/80b2f9f1bbffe7d19a6ee879b322d8ac974b7aa3
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/scipy/scipy/compare/refs/tags/v1.14.1...v1.15.0

Changelog: https://github.com/scipy/scipy/releases/tag/v1.15.0
---
 pkgs/development/python-modules/scipy/default.nix | 14 ++++----------
 1 file changed, 4 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
index ad7b85eb7170..9372e5f9934f 100644
--- a/pkgs/development/python-modules/scipy/default.nix
+++ b/pkgs/development/python-modules/scipy/default.nix
@@ -34,7 +34,7 @@
 
   # tests
   hypothesis,
-  pytest7CheckHook,
+  pytestCheckHook,
   pytest-xdist,
 
   # Reverse dependency
@@ -48,8 +48,8 @@ let
   #     nix-shell maintainers/scripts/update.nix --argstr package python3.pkgs.scipy
   #
   # The update script uses sed regexes to replace them with the updated hashes.
-  version = "1.14.1";
-  srcHash = "sha256-eYuUHr9wZMXvEsIhssGR35JnRBNGaOL/j1LNM5sHuYY=";
+  version = "1.15.0";
+  srcHash = "sha256-HAL9Ebfrm08UiSzWrgXQpoYLh5Nz57ykLz2EMBaygN0=";
   datasetsHashes = {
     ascent = "1qjp35ncrniq9rhzb14icwwykqg2208hcssznn3hz27w39615kh3";
     ecg = "1bwbjp43b7znnwha5hv6wiz3g0bhwrpqpi75s12zidxrbwvd62pj";
@@ -92,11 +92,6 @@ buildPythonPackage {
     })
   ];
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "pybind11>=2.12.0,<2.13.0" "pybind11>=2.12.0" \
-  '';
-
   build-system =
     [
       cython
@@ -129,8 +124,7 @@ buildPythonPackage {
 
   nativeCheckInputs = [
     hypothesis
-    # Failed: DID NOT WARN. No warnings of type (<class 'DeprecationWarning'>, <class 'PendingDeprecationWarning'>, <class 'FutureWarning'>) were emitted.
-    pytest7CheckHook
+    pytestCheckHook
     pytest-xdist
   ];
 
