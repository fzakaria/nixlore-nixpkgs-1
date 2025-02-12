From: "blackzeshi" <105582686+zeshi09@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/26] change to new version and trying to resolve comments
Date: Wed, 12 Feb 2025 13:47:44 +0000
Message-ID: <381460.patch.5869499d617e@nixpkgs.nixlore.dev>
In-Reply-To: <381460@nixpkgs.nixlore.dev>
References: <381460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381460/commits/5869499d617ea9b4cf0a56ae10857cff18942d9d
X-GitHub-Login: zeshi09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |   2 +-
 .../python-modules/posting/default.nix        | 129 +++++++++++-------
 2 files changed, 78 insertions(+), 53 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 7069a545b9e1..72053244fc84 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3122,7 +3122,7 @@
   blackzeshi = {
     name = "Blackzeshi";
     email = "student7488@gmail.com";
-    gihub = "zeshi09"
+    gihub = "zeshi09";
     githubId = 105582686;
   };
   blankparticle = {
diff --git a/pkgs/development/python-modules/posting/default.nix b/pkgs/development/python-modules/posting/default.nix
index 6419afa572c3..cb12ca5be9ab 100644
--- a/pkgs/development/python-modules/posting/default.nix
+++ b/pkgs/development/python-modules/posting/default.nix
@@ -1,13 +1,36 @@
-{ pkgs ? import <nixpkgs> {} }: let
-  python3Packages = pkgs.python3Packages;
+{
+  buildPythonPackage,
+  hatchling,
+  pkgs,
+  fetchFromGitHub,
+  python3Packages,
+}: let
+  openapi-pydantic = buildPythonPackage rec {
+    pname = "openapi_pydantic";
+    version = "0.5.0";
 
-  textual-0_86_2 = python3Packages.buildPythonPackage rec {
+    src = python3Packages.fetchPypi {
+      inherit pname version;
+      sha256 = "sha256-pI+I4pBKBW4e9tRyjPsvNqoyE84ZT7CfwEJZuQBxZfA=";
+    };
+
+    propagatedBuildInputs = with python3Packages; [
+      pydantic
+    ];
+
+    pyproject = true;
+    nativeBuildInputs = with python3Packages; [
+      poetry-core
+    ];
+  };
+
+  textual-2_1_2 = buildPythonPackage rec {
     pname = "textual";
-    version = "0.86.2";
+    version = "2.1.2";
 
     src = python3Packages.fetchPypi {
       inherit pname version;
-      sha256 = "sha256-Qwc/nrUtDzilry8SS6aLN4+R0mDfSxyS84Sjtcu7y3A=";
+      sha256 = "sha256-quP5/eAMdEC+AOPDrBieAtAU9SmK/cMhMvk0gPngkUY=";
     };
 
     propagatedBuildInputs = with python3Packages; [
@@ -17,7 +40,7 @@
       linkify-it-py
     ];
 
-    format = "pyproject";
+    pyproject = true;
     nativeBuildInputs = with python3Packages; [
       poetry-core
     ];
@@ -25,63 +48,65 @@
 
   textual-autocomplete = python3Packages.buildPythonPackage rec {
     pname = "textual_autocomplete";
-    version = "3.0.0a13";
+    version = "4.0.0a0";
 
     src = python3Packages.fetchPypi {
       inherit pname version;
-      sha256 = "sha256-21pK6VbdfW3s5T9/aV6X8qt1gZ3Za4ocBk7Flms6sRM=";
+      sha256 = "sha256-wsjmgODvFgfbyqxW3jsH88JC8z0TZQOChLgics7wAHY=";
     };
 
-    propagatedBuildInputs = with python3Packages; [
-      textual-0_86_2
+    propagatedBuildInputs = [
+      textual-2_1_2
     ];
 
     format = "pyproject";
-    nativeBuildInputs = with python3Packages; [
+    nativeBuildInputs = [
       hatchling
     ];
   };
+in
+  buildPythonPackage rec {
+    pname = "posting";
+    version = "2.5.4";
 
-in python3Packages.buildPythonPackage rec {
-  pname = "posting";
-  version = "2.3.0";
+    src = fetchFromGitHub {
+      owner = "darrenburns";
+      repo = "posting";
+      rev = version;
+      sha256 = "sha256-6nFQSGCdmR4qZuleiY0xh76WgBIjs9OZtfpc16b4iws=";
+    };
 
-  src = python3Packages.fetchFromGitHub {
-    owner = "darrenburns";
-    repo = "posting";
-    rev = version;
-    sha256 = "sha256-lL85gJxFw8/e8Js+UCE9VxBMcmWRUkHh8Cq5wTC93KA=";
-  };
+    nativeBuildInputs = [
+      hatchling
+    ];
 
-  nativeBuildInputs = with python3Packages; [
-    hatchling
-  ];
-
-  propagatedBuildInputs = with python3Packages; [
-    httpx
-    textual-0_86_2
-    textual-autocomplete
-    click
-    xdg-base-dirs
-    click-default-group
-    pyperclip
-    pyyaml
-    pydantic-settings
-    python-dotenv
-    watchfiles
-    rich
-    toml
-    pydantic
-    typer
-  ];
-
-  format = "pyproject";
-  doCheck = false;
-  pythonImportsCheck = ["posting"];
-
-  meta = with pkgs.lib; {
-    description = "Command-line HTTP client";
-    homepage = "https://github.com/darrenburns/posting";
-    license = licenses.mit;
-  };
-}
+    propagatedBuildInputs = with python3Packages; [
+      httpx
+      textual-2_1_2
+      textual-autocomplete
+      openapi-pydantic
+      click
+      xdg-base-dirs
+      click-default-group
+      pyperclip
+      pyyaml
+      pydantic-settings
+      python-dotenv
+      watchfiles
+      rich
+      toml
+      pydantic
+      typer
+    ];
+
+    pyproject = true;
+    doCheck = true;
+    pythonImportsCheck = ["posting"];
+
+    meta = with pkgs.lib; {
+      description = "Command-line HTTP client";
+      homepage = "https://github.com/darrenburns/posting";
+      license = licenses.mit;
+      maintainers = [lib.maintainers.blackzeshi];
+    };
+  }
