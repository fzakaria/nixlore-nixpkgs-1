From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.reflex-chakra: init at 0.5.10
Date: Thu, 29 Aug 2024 02:32:22 +0000
Message-ID: <338084.patch.60bbfedbddf1@nixpkgs.nixlore.dev>
In-Reply-To: <338084@nixpkgs.nixlore.dev>
References: <338084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338084/commits/60bbfedbddf136a4772a7e0cbe1d8675e12bf56b
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/reflex-chakra/default.nix  | 40 +++++++++++++++++++
 .../python-modules/reflex/default.nix         | 16 ++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/reflex-chakra/default.nix

diff --git a/pkgs/development/python-modules/reflex-chakra/default.nix b/pkgs/development/python-modules/reflex-chakra/default.nix
new file mode 100644
index 000000000000..320742b6e02a
--- /dev/null
+++ b/pkgs/development/python-modules/reflex-chakra/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  reflex,
+}:
+
+buildPythonPackage rec {
+  pname = "reflex-chakra";
+  version = "0.5.10";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "reflex-dev";
+    repo = "reflex-chakra";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-EEU2BdkAJ3jPGMUCfXprUIGTXRbOK+uFtoWmjrBsclY=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  buildInputs = [ reflex.sans-reverse-dependencies ];
+  # ensuring we don't propagate this intermediate build
+  disallowedReferences = [ reflex.sans-reverse-dependencies ];
+
+  pythonImportsCheck = [
+    "reflex_chakra"
+  ];
+
+  meta = {
+    description = "Chakra Implementation in Reflex";
+    homepage = "https://github.com/reflex-dev/reflex-chakra/";
+    changelog = "https://github.com/reflex-dev/reflex-chakra/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ pbsds ];
+  };
+}
diff --git a/pkgs/development/python-modules/reflex/default.nix b/pkgs/development/python-modules/reflex/default.nix
index 75b5198e0663..95db77840a3c 100644
--- a/pkgs/development/python-modules/reflex/default.nix
+++ b/pkgs/development/python-modules/reflex/default.nix
@@ -28,6 +28,7 @@
   python-multipart,
   python-socketio,
   redis,
+  reflex,
   reflex-hosting-cli,
   rich,
   sqlmodel,
@@ -125,6 +126,21 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "reflex" ];
 
+  # Cyclic dependencies are fun!
+  # This is reflex without reflex-chakra
+  passthru.sans-reverse-dependencies =
+    (reflex.override (old: {
+      reflex-chakra = null;
+    })).overridePythonAttrs
+      (old: {
+        pname = old.pname + "-sans-reverse-dependencies";
+        pythonRemoveDeps = (old.pythonRemoveDeps or [ ]) ++ [ "reflex-chakra" ];
+        doInstallCheck = false;
+        doCheck = false;
+        pythonImportsCheck = null;
+        dontCheckRuntimeDeps = true;
+      });
+
   meta = with lib; {
     description = "Web apps in pure Python";
     homepage = "https://github.com/reflex-dev/reflex";
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index af6585bf9b5e..2ae72806dcec 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13658,6 +13658,8 @@ self: super: with self; {
 
   reflex = callPackage ../development/python-modules/reflex { };
 
+  reflex-chakra = callPackage ../development/python-modules/reflex-chakra { };
+
   reflex-hosting-cli = callPackage ../development/python-modules/reflex-hosting-cli { };
 
   reflink = callPackage ../development/python-modules/reflink { };
