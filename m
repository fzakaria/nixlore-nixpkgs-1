From: "hellwolf" <hellwolf@freehell.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] slither-analyzer: 0.10.3 -> 0.10.4
Date: Mon, 26 Aug 2024 20:01:26 +0000
Message-ID: <337542.patch.f5717129a1ff@nixpkgs.nixlore.dev>
In-Reply-To: <337542@nixpkgs.nixlore.dev>
References: <337542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337542/commits/f5717129a1ff0eab0eba2fc77bf881927cca7bf8
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slither-analyzer/package.nix | 15 ++++++++-------
 pkgs/top-level/python-packages.nix           |  2 --
 2 files changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/sl/slither-analyzer/package.nix b/pkgs/by-name/sl/slither-analyzer/package.nix
index 1af4ee5d473f..85e9c65a80b6 100644
--- a/pkgs/by-name/sl/slither-analyzer/package.nix
+++ b/pkgs/by-name/sl/slither-analyzer/package.nix
@@ -7,29 +7,30 @@
   nix-update-script,
   solc,
   withSolc ? false,
-  testers
+  testers,
 }:
 
 python3Packages.buildPythonApplication rec {
   pname = "slither-analyzer";
-  version = "0.10.3";
+  version = "0.10.4";
   pyproject = true;
 
-  disabled = python3Packages.pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "crytic";
     repo = "slither";
     rev = "refs/tags/${version}";
-    hash = "sha256-KWLv0tpd1FHZ9apipVPWw6VjtfYpngsH7XDQQ3luBZA=";
+    hash = "sha256-UtpeE5tICBbK7TR9ZnwNYfPVNUOSkhUh2qnVQO21SYs=";
   };
 
   nativeBuildInputs = [
     makeWrapper
-    python3Packages.setuptools-scm
   ];
 
-  propagatedBuildInputs = with python3Packages; [
+  build-system = with python3Packages; [
+    setuptools-scm
+  ];
+
+  dependencies = with python3Packages; [
     crytic-compile
     web3
     packaging
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6b9fe76e975d..003a0a5dde41 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14352,8 +14352,6 @@ self: super: with self; {
 
   slicerator = callPackage ../development/python-modules/slicerator { };
 
-  slither-analyzer = callPackage ../development/python-modules/slither-analyzer { };
-
   slimit = callPackage ../development/python-modules/slimit { };
 
   slixmpp = callPackage ../development/python-modules/slixmpp {
