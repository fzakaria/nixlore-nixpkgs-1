From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.strt: migrate to pytest-cov-stub
Date: Tue, 30 Jul 2024 17:05:10 +0000
Message-ID: <331129.patch.1e94f981f587@nixpkgs.nixlore.dev>
In-Reply-To: <331129@nixpkgs.nixlore.dev>
References: <331129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331129/commits/1e94f981f5872430fbb8f3297b20bcb889e1e9e2
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f38a12b0c673b765044058417192331154200563)
---
 pkgs/development/python-modules/strct/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/strct/default.nix b/pkgs/development/python-modules/strct/default.nix
index f0a7a6bdf2dc..d1d24740e1f2 100644
--- a/pkgs/development/python-modules/strct/default.nix
+++ b/pkgs/development/python-modules/strct/default.nix
@@ -4,6 +4,7 @@
   buildPythonPackage,
   setuptools,
   pytestCheckHook,
+  pytest-cov-stub,
   sortedcontainers,
 }:
 
@@ -19,13 +20,6 @@ buildPythonPackage rec {
     hash = "sha256-uPM2U+emZUCGqEhIeTBmaOu8eSfK4arqvv9bItBWpUs=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail  \
-        '"--cov' \
-        '#"--cov'
-  '';
-
   # don't append .dev0 to version
   env.RELEASING_PROCESS = "1";
 
@@ -33,6 +27,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
+    pytest-cov-stub
     sortedcontainers
   ];
 
