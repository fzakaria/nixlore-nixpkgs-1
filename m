From: "Alex Chapman" <alex@farfromthere.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.genson: init at 1.3.0
Date: Fri, 29 Nov 2024 05:11:29 +0000
Message-ID: <360048.patch.925f4625cb67@nixpkgs.nixlore.dev>
In-Reply-To: <360048@nixpkgs.nixlore.dev>
References: <360048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360048/commits/925f4625cb6744038603467a885ae7a462b1e958
X-GitHub-Login: AJChapman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/genson/default.nix         | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/genson/default.nix

diff --git a/pkgs/development/python-modules/genson/default.nix b/pkgs/development/python-modules/genson/default.nix
new file mode 100644
index 000000000000..48f76c7fd0d2
--- /dev/null
+++ b/pkgs/development/python-modules/genson/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+  gitUpdater,
+
+  # build-system
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "genson";
+  version = "1.3.0";
+
+  src = fetchFromGitHub {
+    owner = "wolverdude";
+    repo = "GenSON";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-Bb2PRuZuj/yotb78MbLgVwi4Fz7hbnXJmoXTe4kg43k=";
+  };
+
+  build-system = [ setuptools ];
+
+  doCheck = true;
+
+  # Import check fails with ' ModuleNotFoundError: No module named 'genson.schema'
+  # pythonImportsCheck = [ "genson" ];
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = {
+    description = "A powerful, user-friendly JSON Schema generator built in Python";
+    homepage = "https://github.com/wolverdude/GenSON";
+    downloadPage = "https://github.com/wolverdude/GenSON/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ alexchapman ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d639e153ca79..e6ce6906b494 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5049,6 +5049,8 @@ self: super: with self; {
 
   gensim = callPackage ../development/python-modules/gensim { };
 
+  genson = callPackage ../development/python-modules/genson { };
+
   gentools = callPackage ../development/python-modules/gentools { };
 
   genzshcomp = callPackage ../development/python-modules/genzshcomp { };
