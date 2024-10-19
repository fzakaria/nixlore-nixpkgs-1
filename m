From: "Jan Schill" <janschill@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.files-to-prompt: init at 0.4
Date: Sat, 19 Oct 2024 12:57:12 +0000
Message-ID: <349767.patch.03160e29dabe@nixpkgs.nixlore.dev>
In-Reply-To: <349767@nixpkgs.nixlore.dev>
References: <349767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349767/commits/03160e29dabeace74ea7380cba2338e256661f5e
X-GitHub-Login: janschill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../files-to-prompt/default.nix               | 33 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 pkgs/top-level/python-packages.nix            |  2 ++
 3 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/files-to-prompt/default.nix

diff --git a/pkgs/development/python-modules/files-to-prompt/default.nix b/pkgs/development/python-modules/files-to-prompt/default.nix
new file mode 100644
index 000000000000..683bae83b685
--- /dev/null
+++ b/pkgs/development/python-modules/files-to-prompt/default.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  click,
+}:
+buildPythonPackage rec {
+  pname = "files-to-prompt";
+  version = "0.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "simonw";
+    repo = "files-to-prompt";
+    rev = "refs/tags/${version}";
+    hash = "sha256:gl3j0ok/hlFfIF3HhhzYrUZuNlAtU7y+Ej29sQv9tP4=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ click ];
+
+  pythonImportsCheck = [ "files_to_prompt" ];
+
+  meta = with lib; {
+    description = "Concatenate a directory full of files into a single prompt for use with LLMs";
+    homepage = "https://github.com/simonw/files-to-prompt";
+    changelog = "https://github.com/simonw/files-to-prompt/releases/tag/${version}";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ janschill ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 85dc76a96bfc..8b912fa836d9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14497,6 +14497,8 @@ with pkgs;
 
   filecheck = with python3Packages; toPythonApplication filecheck;
 
+  files-to-prompt = with python3Packages; toPythonApplication files-to-prompt;
+
   firrtl = callPackage ../development/compilers/firrtl { };
 
   flasm = callPackage ../development/compilers/flasm { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0db51ceecb22..365de47402e2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4425,6 +4425,8 @@ self: super: with self; {
 
   filetype = callPackage ../development/python-modules/filetype { };
 
+  files-to-prompt = callPackage ../development/python-modules/files-to-prompt { };
+
   filterpy = callPackage ../development/python-modules/filterpy { };
 
   finalfusion = callPackage ../development/python-modules/finalfusion { };
