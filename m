From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.githubkit: refactor
Date: Sat, 20 Apr 2024 14:30:15 +0000
Message-ID: <305562.patch.44cd30279613@nixpkgs.nixlore.dev>
In-Reply-To: <305562@nixpkgs.nixlore.dev>
References: <305562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305562/commits/44cd302796135026a743cc442485670adada14ee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/githubkit/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/python-modules/githubkit/default.nix b/pkgs/development/python-modules/githubkit/default.nix
index 8c2e54f8f1c4..8c5284f65129 100644
--- a/pkgs/development/python-modules/githubkit/default.nix
+++ b/pkgs/development/python-modules/githubkit/default.nix
@@ -10,7 +10,6 @@
 , pytest-xdist
 , pytestCheckHook
 , pythonOlder
-, pythonRelaxDepsHook
 , typing-extensions
 }:
 
@@ -28,10 +27,6 @@ buildPythonPackage rec {
     hash = "sha256-uxXRDavp5c3e1MOZR2B4wUxEHh6K81avTeaIVsOdup8=";
   };
 
-  pythonRelaxDeps = [
-    "hishel"
-  ];
-
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail "--cov=githubkit --cov-append --cov-report=term-missing" ""
@@ -39,7 +34,6 @@ buildPythonPackage rec {
 
   build-system = [
     poetry-core
-    pythonRelaxDepsHook
   ];
 
   dependencies = [
