From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.eseries: init at 1.2.1-unstable-2023-12-17
Date: Fri, 07 Mar 2025 16:59:53 +0000
Message-ID: <387962.patch.93ceb27fb830@nixpkgs.nixlore.dev>
In-Reply-To: <387962@nixpkgs.nixlore.dev>
References: <387962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387962/commits/93ceb27fb830c778fab50bbd3988c0f97061652a
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/eseries/default.nix        | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/eseries/default.nix

diff --git a/pkgs/development/python-modules/eseries/default.nix b/pkgs/development/python-modules/eseries/default.nix
new file mode 100644
index 000000000000..2db32b229bb8
--- /dev/null
+++ b/pkgs/development/python-modules/eseries/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  docopt-subcommands,
+  future,
+  pytestCheckHook,
+  hypothesis,
+}:
+
+buildPythonPackage {
+  pname = "eseries";
+  version = "1.2.1-unstable-2023-12-17";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "rob-smallshire";
+    repo = "eseries";
+    rev = "3becd72de8b1b533b4a637169022231271a934fb"; # no tags
+    hash = "sha256-iQBh4L+t24pOBh86wEqu5e6/RUmTQdCX+rOV/H2ywaY=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    docopt-subcommands
+    future
+  ];
+
+  pythonImportsCheck = [ "eseries" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    hypothesis
+  ];
+
+  meta = {
+    description = "Find value in the E-series used for electronic components values";
+    homepage = "https://github.com/rob-smallshire/eseries";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sigmanificient ];
+    mainProgram = "eseries";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9146579d4e41..68d64a0e3516 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4293,6 +4293,8 @@ self: super: with self; {
 
   es-client = callPackage ../development/python-modules/es-client { };
 
+  eseries = callPackage ../development/python-modules/eseries { };
+
   esig = callPackage ../development/python-modules/esig { };
 
   espeak-phonemizer = callPackage ../development/python-modules/espeak-phonemizer { };
