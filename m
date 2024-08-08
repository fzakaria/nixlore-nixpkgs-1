From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.homf: add checks
Date: Thu, 08 Aug 2024 11:27:45 +0000
Message-ID: <333211.patch.73fb7b0557f1@nixpkgs.nixlore.dev>
In-Reply-To: <333211@nixpkgs.nixlore.dev>
References: <333211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333211/commits/73fb7b0557f1b0d18c70022cfa660bb1bc78f295
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/homf/default.nix           |  8 +++-
 .../development/python-modules/homf/tests.nix | 43 +++++++++++++++++++
 2 files changed, 50 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/homf/tests.nix

diff --git a/pkgs/development/python-modules/homf/default.nix b/pkgs/development/python-modules/homf/default.nix
index 62185521fa61..cd58234c2349 100644
--- a/pkgs/development/python-modules/homf/default.nix
+++ b/pkgs/development/python-modules/homf/default.nix
@@ -1,9 +1,11 @@
 {
   lib,
   buildPythonPackage,
+  callPackage,
   fetchFromGitHub,
   # pytestCheckHook,
   pythonOlder,
+  versionCheckHook,
 
   hatchling,
   packaging,
@@ -25,7 +27,6 @@ buildPythonPackage rec {
   build-system = [ hatchling ];
 
   pythonRelaxDeps = [ "packaging" ];
-
   dependencies = [ packaging ];
 
   pythonImportsCheck = [
@@ -39,6 +40,11 @@ buildPythonPackage rec {
   # nativeCheckInputs = [ pytestCheckHook ];
   # pytestFlagsArray = [ "-m 'not network'" ];
 
+  nativeBuildInputs = [ versionCheckHook ];
+
+  # (Ab)using `callPackage` as a fix-point operator, so tests can use the `homf` drv
+  passthru.tests = callPackage ./tests.nix { };
+
   meta = with lib; {
     description = "Asset download tool for GitHub Releases, PyPi, etc.";
     mainProgram = "homf";
diff --git a/pkgs/development/python-modules/homf/tests.nix b/pkgs/development/python-modules/homf/tests.nix
new file mode 100644
index 000000000000..a883334ce40d
--- /dev/null
+++ b/pkgs/development/python-modules/homf/tests.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  runCommand,
+  testers,
+
+  cacert,
+  homf,
+}:
+let
+  # runs homf, putting the fetched artefacts in the drv output
+  Homf =
+    subcommand:
+    {
+      pkgName,
+      version,
+      hash,
+    }:
+    # testers.runCommand ensures we have an FOD, so the command has network access,
+    #  yet the test is rerun whenever one of its inputs changes.
+    testers.runCommand {
+      name = "homf-${subcommand}-${pkgName}";
+      script = "homf ${subcommand} --directory $out ${pkgName} ${version}";
+      nativeBuildInputs = [
+        cacert
+        homf
+      ];
+      inherit hash;
+    };
+in
+
+lib.mapAttrs Homf {
+  pypi = {
+    pkgName = "homf";
+    version = "1.1.1"; # pinned so updating homf won't invalidate hashes
+    hash = "sha256-zpdt7+zTaGkLG6xYoTZVw/kUek0/MrCqvljfLxNB94A=";
+  };
+
+  github = {
+    pkgName = "duckinator/homf";
+    version = "v1.1.1";
+    hash = "sha256-NeEz8wZqDWYUnrgsknXWHzhWdk8cPW8mknKS3+/dngQ=";
+  };
+}
