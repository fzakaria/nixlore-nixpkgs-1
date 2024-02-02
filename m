From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python3Packages.babeltrace, python3Packages.babeltrace2: Explain use of PYTHON environment variable
Date: Fri, 02 Feb 2024 01:30:55 +0000
Message-ID: <285681.patch.8831cd4b052a@nixpkgs.nixlore.dev>
In-Reply-To: <285681@nixpkgs.nixlore.dev>
References: <285681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285681/commits/8831cd4b052a95bb3aee7017234d1f7b274e0b55
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/babeltrace/default.nix  | 4 ++++
 pkgs/development/python-modules/babeltrace2/default.nix | 4 ++++
 2 files changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/babeltrace/default.nix b/pkgs/development/python-modules/babeltrace/default.nix
index 3cfe1911fd54..6b4e56262c9a 100644
--- a/pkgs/development/python-modules/babeltrace/default.nix
+++ b/pkgs/development/python-modules/babeltrace/default.nix
@@ -9,6 +9,10 @@ toPythonModule (babeltrace.overrideAttrs ({ nativeBuildInputs ? [ ], configureFl
 
   configureFlags = configureFlags ++ [ "--enable-python-bindings" ];
 
+  # Nix treats nativeBuildInputs specially for cross-compilation, but in this
+  # case, cross-compilation is accounted for explicitly. Using the variables
+  # ensures that the platform setup isn't messed with further. It also allows
+  # regular Python to be added in the future if it is ever needed.
   PYTHON = "${python.pythonOnBuildForHost}/bin/python";
   PYTHON_CONFIG = "${python.pythonOnBuildForHost}/bin/python-config";
 }))
diff --git a/pkgs/development/python-modules/babeltrace2/default.nix b/pkgs/development/python-modules/babeltrace2/default.nix
index 8a4ec144397a..5ef4cf65c1a0 100644
--- a/pkgs/development/python-modules/babeltrace2/default.nix
+++ b/pkgs/development/python-modules/babeltrace2/default.nix
@@ -12,6 +12,10 @@ toPythonModule (babeltrace2.overrideAttrs ({ nativeBuildInputs ? [ ], configureF
     "--enable-python-plugins"
   ];
 
+  # Nix treats nativeBuildInputs specially for cross-compilation, but in this
+  # case, cross-compilation is accounted for explicitly. Using the variables
+  # ensures that the platform setup isn't messed with further. It also allows
+  # regular Python to be added in the future if it is ever needed.
   PYTHON = "${python.pythonOnBuildForHost}/bin/python";
   PYTHON_CONFIG = "${python.pythonOnBuildForHost}/bin/python-config";
 }))
