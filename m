From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python312Packages.tempman: init at 0.1.3
Date: Mon, 16 Dec 2024 20:13:11 +0000
Message-ID: <365681.patch.60a5a610fdee@nixpkgs.nixlore.dev>
In-Reply-To: <365681@nixpkgs.nixlore.dev>
References: <365681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365681/commits/60a5a610fdee17e20077d705d7422af8d6391f79
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tempman/default.nix        | 19 ++++++++++---------
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 12 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/tempman/default.nix b/pkgs/development/python-modules/tempman/default.nix
index 8941d3e73313..1b6780adff64 100644
--- a/pkgs/development/python-modules/tempman/default.nix
+++ b/pkgs/development/python-modules/tempman/default.nix
@@ -3,7 +3,8 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
-  wheel,
+  pytestCheckHook,
+  gitUpdater,
 }:
 
 buildPythonPackage rec {
@@ -14,7 +15,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "mwilliamson";
     repo = "python-tempman";
-    rev = version;
+    tag = version;
     hash = "sha256-EHTnlT3vcmyjyyS3QCJXjAuZqOEc0i11rEb6zfX6rDY=";
   };
 
@@ -23,14 +24,14 @@ buildPythonPackage rec {
       --replace-fail 'read("README")' '""'
   '';
 
-  build-system = [
-    setuptools
-    wheel
-  ];
+  build-system = [ setuptools ];
 
-  pythonImportsCheck = [
-    "tempman"
-  ];
+  pythonImportsCheck = [ "tempman" ];
+
+  # Disabling tests, they rely on dependencies that are outdated and not supported
+  doCheck = false;
+
+  passthru.updateScripts = gitUpdater { };
 
   meta = {
     description = "Create and clean up temporary directories";
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 16f7bafdb851..af7312a53c76 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15753,6 +15753,8 @@ self: super: with self; {
 
   templateflow = callPackage ../development/python-modules/templateflow { };
 
+  tempman = callPackage ../development/python-modules/tempman { };
+
   tempora = callPackage ../development/python-modules/tempora { };
 
   tenacity = callPackage ../development/python-modules/tenacity { };
