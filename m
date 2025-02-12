From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ansible: consolidate setuptools replace
Date: Wed, 12 Feb 2025 19:17:48 +0000
Message-ID: <381523.patch.144ab8d5c4a2@nixpkgs.nixlore.dev>
In-Reply-To: <381523@nixpkgs.nixlore.dev>
References: <381523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381523/commits/144ab8d5c4a21a89cbcf913e0e9dc350fe606acd
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/ansible/core.nix |  3 +--
 pkgs/top-level/all-packages.nix                 | 17 -----------------
 2 files changed, 1 insertion(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/ansible/core.nix b/pkgs/development/python-modules/ansible/core.nix
index 3be6d5c6a68a..5f67400c5a39 100644
--- a/pkgs/development/python-modules/ansible/core.nix
+++ b/pkgs/development/python-modules/ansible/core.nix
@@ -49,8 +49,7 @@ buildPythonPackage rec {
 
     patchShebangs --build packaging/cli-doc/build.py
 
-    substituteInPlace pyproject.toml \
-      --replace-fail "setuptools >= 66.1.0, <= 75.6.0" setuptools
+    sed -E 's|"setuptools[0-9 <>=.,]+"|"setuptools"|g' -i pyproject.toml
   '';
 
   nativeBuildInputs = [
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 74a0806edebc..182af4fb4401 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7465,16 +7465,6 @@ with pkgs;
       inherit version;
       hash = "sha256-Ob6KeYaix9NgabDZciC8L2eDxl/qfG1+Di0A0ayK+Hc=";
     };
-
-    postPatch = ''
-      substituteInPlace lib/ansible/executor/task_executor.py \
-        --replace "[python," "["
-
-      patchShebangs --build packaging/cli-doc/build.py
-
-      substituteInPlace pyproject.toml \
-        --replace-fail "setuptools >= 66.1.0, <= 75.8.0" setuptools
-    '';
   }));
   ansible_2_16 = python3Packages.toPythonApplication (python3Packages.ansible-core.overridePythonAttrs (oldAttrs: rec {
     version = "2.16.8";
@@ -7482,13 +7472,6 @@ with pkgs;
       inherit version;
       hash = "sha256-WeSqQO1azbTvm789BYkY//k/ZqFJNz2BWciilgRBC9o=";
     };
-
-    postPatch = ''
-      substituteInPlace lib/ansible/executor/task_executor.py \
-        --replace "[python," "["
-
-      patchShebangs --build packaging/cli-doc/build.py
-    '';
   }));
 
   ansible-builder = with python3Packages; toPythonApplication ansible-builder;
