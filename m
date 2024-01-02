From: "Matthieu Coudron" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] jupyter-kernel: refactor to use jupyterLib
Date: Tue, 02 Jan 2024 17:25:57 +0000
Message-ID: <278315.patch.bba1535c26ff@nixpkgs.nixlore.dev>
In-Reply-To: <278315@nixpkgs.nixlore.dev>
References: <278315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278315/commits/bba1535c26ff39622ab533cb95d2fd68fc0a5d99
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/jupyter/kernel.nix | 18 ++----------------
 pkgs/top-level/all-packages.nix              |  1 +
 2 files changed, 3 insertions(+), 16 deletions(-)

diff --git a/pkgs/applications/editors/jupyter/kernel.nix b/pkgs/applications/editors/jupyter/kernel.nix
index 3640de28e8ac..cc40a2fc3fb2 100644
--- a/pkgs/applications/editors/jupyter/kernel.nix
+++ b/pkgs/applications/editors/jupyter/kernel.nix
@@ -1,23 +1,9 @@
-{ lib, stdenv, python3}:
+{ lib, stdenv, python3, jupyterLib }:
 
 let
 
   default = {
-    python3 = let
-      env = (python3.withPackages (ps: with ps; [ ipykernel ]));
-    in {
-      displayName = "Python 3";
-      argv = [
-        env.interpreter
-        "-m"
-        "ipykernel_launcher"
-        "-f"
-        "{connection_file}"
-      ];
-      language = "python";
-      logo32 = "${env}/${env.sitePackages}/ipykernel/resources/logo-32x32.png";
-      logo64 = "${env}/${env.sitePackages}/ipykernel/resources/logo-64x64.png";
-    };
+    python3 = jupyterLib.mkKernelFromPythonEnv (python3.withPackages (ps: []));
   };
 
 in
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 26f01082edd5..06c0f51944ac 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9721,6 +9721,7 @@ with pkgs;
   jupp = callPackage ../applications/editors/jupp { };
 
   jupyter = callPackage ../applications/editors/jupyter { };
+  jupyterLib = callPackage ../applications/editors/jupyter/lib.nix { };
 
   jupyter-all = jupyter.override {
     definitions = {
