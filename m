From: "zeshi" <105582686+zeshi09@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/26] Create default.nix
Date: Wed, 12 Feb 2025 13:47:36 +0000
Message-ID: <381460.patch.72a7d7355d83@nixpkgs.nixlore.dev>
In-Reply-To: <381460@nixpkgs.nixlore.dev>
References: <381460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381460/commits/72a7d7355d833b84c6c163e69e5952bf11ee14f3
X-GitHub-Login: zeshi09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add posting app for http api
---
 .../python-modules/posting/default.nix        | 85 +++++++++++++++++++
 1 file changed, 85 insertions(+)
 create mode 100644 pkgs/development/python-modules/posting/default.nix

diff --git a/pkgs/development/python-modules/posting/default.nix b/pkgs/development/python-modules/posting/default.nix
new file mode 100644
index 000000000000..e5b17fd636d8
--- /dev/null
+++ b/pkgs/development/python-modules/posting/default.nix
@@ -0,0 +1,85 @@
+{pkgs ? import <nixpkgs> {}}: let
+  textual-0_86_2 = pkgs.python3Packages.buildPythonPackage rec {
+    pname = "textual";
+    version = "0.86.2";
+
+    src = pkgs.fetchPypi {
+      inherit pname version;
+      sha256 = "sha256-Qwc/nrUtDzilry8SS6aLN4+R0mDfSxyS84Sjtcu7y3A=";
+    };
+
+    propagatedBuildInputs = with pkgs.python3Packages; [
+      rich
+      platformdirs
+      typing-extensions
+      linkify-it-py
+    ];
+
+    format = "pyproject";
+    nativeBuildInputs = with pkgs.python312Packages; [
+      poetry-core
+    ];
+  };
+
+  textual-autocomplete = pkgs.python3Packages.buildPythonPackage rec {
+    pname = "textual_autocomplete";
+    version = "3.0.0a13";
+
+    src = pkgs.fetchPypi {
+      inherit pname version;
+      sha256 = "sha256-21pK6VbdfW3s5T9/aV6X8qt1gZ3Za4ocBk7Flms6sRM=";
+    };
+
+    propagatedBuildInputs = with pkgs.python3Packages; [
+      textual-0_86_2
+    ];
+
+    format = "pyproject";
+    nativeBuildInputs = with pkgs.python312Packages; [
+      hatchling
+    ];
+  };
+in
+  pkgs.python3Packages.buildPythonPackage rec {
+    pname = "posting";
+    version = "2.3.0";
+
+    src = pkgs.fetchFromGitHub {
+      owner = "darrenburns";
+      repo = "posting";
+      rev = version;
+      sha256 = "sha256-lL85gJxFw8/e8Js+UCE9VxBMcmWRUkHh8Cq5wTC93KA=";
+    };
+
+    nativeBuildInputs = with pkgs.python312Packages; [
+      hatchling
+    ];
+
+    propagatedBuildInputs = with pkgs.python312Packages; [
+      httpx
+      textual-0_86_2
+      textual-autocomplete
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
+    format = "pyproject";
+    doCheck = false;
+    pythonImportsCheck = ["posting"];
+
+    meta = with pkgs.lib; {
+      description = "Command-line HTTP client";
+      homepage = "https://github.com/darrenburns/posting";
+      license = licenses.mit;
+    };
+  }
