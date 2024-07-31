From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/21] notobuild: add setup hook to build notofonts
Date: Wed, 31 Jul 2024 17:34:07 +0000
Message-ID: <331341.patch.37889843f13d@nixpkgs.nixlore.dev>
In-Reply-To: <331341@nixpkgs.nixlore.dev>
References: <331341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331341/commits/37889843f13d65b9dabaee42efd6d7a15a786cb1
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../notobuilder/build-bin.patch               | 11 +++++++++
 .../python-modules/notobuilder/default.nix    | 23 ++++++++++++++++++-
 .../python-modules/notobuilder/patchConfig.py | 17 ++++++++++++++
 .../python-modules/notobuilder/setup-hook.sh  | 20 ++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 pkgs/top-level/python-packages.nix            |  2 +-
 6 files changed, 73 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/python-modules/notobuilder/build-bin.patch
 create mode 100644 pkgs/development/python-modules/notobuilder/patchConfig.py
 create mode 100644 pkgs/development/python-modules/notobuilder/setup-hook.sh

diff --git a/pkgs/development/python-modules/notobuilder/build-bin.patch b/pkgs/development/python-modules/notobuilder/build-bin.patch
new file mode 100644
index 000000000000..78767d525168
--- /dev/null
+++ b/pkgs/development/python-modules/notobuilder/build-bin.patch
@@ -0,0 +1,11 @@
+diff --git a/pyproject.toml b/pyproject.toml
+index 9496fa46e7..4a3cf3dca1 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -24,3 +24,6 @@
+     "chevron>=0.10.0",
+     "sh>=1.14.1",
+ ]
++
++[project.scripts]
++notobuilder = "notobuilder.__main__:main"
diff --git a/pkgs/development/python-modules/notobuilder/default.nix b/pkgs/development/python-modules/notobuilder/default.nix
index 16344bdd100e..1a230fe1f5b5 100644
--- a/pkgs/development/python-modules/notobuilder/default.nix
+++ b/pkgs/development/python-modules/notobuilder/default.nix
@@ -17,8 +17,18 @@
   chevron,
   sh,
   ninja,
+  writers,
+  pyyaml,
+  replaceVars,
 }:
 
+let
+  patchConfig = writers.writePython3Bin "notobuilder-patch-config" {
+    libraries = [
+      pyyaml
+    ];
+  } (builtins.readFile ./patchConfig.py);
+in
 buildPythonPackage {
   pname = "notobuilder";
   version = "0-unstable-2026-06-26";
@@ -31,6 +41,10 @@ buildPythonPackage {
     hash = "sha256-pdfWl8rp4tizgb7j0UR7hOW/Ae2dPhTSw1IHljM15LE=";
   };
 
+  patches = [
+    ./build-bin.patch
+  ];
+
   postPatch = ''
     substituteInPlace Lib/notobuilder/__main__.py \
       --replace-fail '"ninja"' '"${lib.getExe ninja}"'
@@ -62,7 +76,14 @@ buildPythonPackage {
     "notoqa"
   ];
 
-  passthru.updateScript = unstableGitUpdater { };
+  setupHook = replaceVars ./setup-hook.sh {
+    patchConfig = lib.getExe patchConfig;
+  };
+
+  passthru = {
+    inherit patchConfig;
+    updateScript = unstableGitUpdater { };
+  };
 
   meta = {
     description = "Python module for building Noto fonts";
diff --git a/pkgs/development/python-modules/notobuilder/patchConfig.py b/pkgs/development/python-modules/notobuilder/patchConfig.py
new file mode 100644
index 000000000000..bc0cb4c7253d
--- /dev/null
+++ b/pkgs/development/python-modules/notobuilder/patchConfig.py
@@ -0,0 +1,17 @@
+import sys
+import yaml
+
+
+def main():
+    file_path = sys.argv[1]
+    with open(file_path, 'r') as file:
+        data = yaml.safe_load(file)
+
+    data.pop('includeSubsets', None)
+
+    with open(file_path, 'w') as file:
+        yaml.safe_dump(data, file)
+
+
+if __name__ == "__main__":
+    main()
diff --git a/pkgs/development/python-modules/notobuilder/setup-hook.sh b/pkgs/development/python-modules/notobuilder/setup-hook.sh
new file mode 100644
index 000000000000..0d7bb00028e7
--- /dev/null
+++ b/pkgs/development/python-modules/notobuilder/setup-hook.sh
@@ -0,0 +1,20 @@
+notoConfigureHook() {
+  @patchConfig@ "sources/config-$fontName.yaml"
+}
+
+notoBuildPhase() {
+  export PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION=python
+  notobuilder "sources/config-$fontName.yaml"
+  rm -rf fonts/*/{unhinted/ttf,googlefonts,unhinted/slim-variable-ttf}
+}
+
+notoInstallPhase() {
+  runHook preInstall
+
+  runHook postInstall
+}
+
+postConfigureHooks+=(notoConfigureHook)
+buildPhase=notoBuildPhase
+installPhase=notoInstallPhase
+dontUseNinjaInstall=true
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f401dca1c03c..65b824b68e8d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8235,6 +8235,8 @@ with pkgs;
 
   mplus-outline-fonts = recurseIntoAttrs (callPackage ../data/fonts/mplus-outline-fonts { });
 
+  notobuilder = with python3Packages; toPythonApplication notobuilder;
+
   noto-fonts-cjk-serif-static = callPackage ../by-name/no/noto-fonts-cjk-serif/package.nix {
     static = true;
   };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dcee2259f2ff..9c8712cafeed 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11920,7 +11920,7 @@ self: super: with self; {
 
   notmuch2 = callPackage ../development/python-modules/notmuch2 { inherit (pkgs) notmuch; };
 
-  notobuilder = callPackage ../development/python-modules/notobuilder { };
+  notobuilder = callPackage ../development/python-modules/notobuilder { inherit (pkgs) ninja; };
 
   notus-scanner = callPackage ../development/python-modules/notus-scanner { };
 
