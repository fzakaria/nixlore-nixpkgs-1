From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.dragonmapper: init at 0.2.7
Date: Sun, 18 Aug 2024 05:23:16 +0000
Message-ID: <335514.patch.e84e2dc4ab8e@nixpkgs.nixlore.dev>
In-Reply-To: <335514@nixpkgs.nixlore.dev>
References: <335514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335514/commits/e84e2dc4ab8e3c1a03a1b86166431c1fc8392a20
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dragonmapper/default.nix   | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/dragonmapper/default.nix

diff --git a/pkgs/development/python-modules/dragonmapper/default.nix b/pkgs/development/python-modules/dragonmapper/default.nix
new file mode 100644
index 000000000000..779ba542e9ca
--- /dev/null
+++ b/pkgs/development/python-modules/dragonmapper/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  unittestCheckHook,
+  hanzidentifier,
+  zhon,
+}:
+
+buildPythonPackage rec {
+  pname = "dragonmapper";
+  version = "0.2.7";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "tsroten";
+    repo = "dragonmapper";
+    tag = "v${version}";
+    hash = "sha256-/02vcjcsUpQA1R1hcp34g/MSzNrKwuEyY5ERQQ5Vemw=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    hanzidentifier
+    zhon
+  ];
+
+  nativeCheckInputs = [ unittestCheckHook ];
+
+  pythonImportsCheck = [ "dragonmapper" ];
+
+  meta = {
+    description = "Identification and conversion functions for Chinese text processing";
+    homepage = "https://github.com/tsroten/dragonmapper";
+    changelog = "https://github.com/tsroten/dragonmapper/blob/${src.rev}/CHANGES.rst";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ShamrockLee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 564d5cd3796d..7f907af86949 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3924,6 +3924,8 @@ self: super: with self; {
 
   dragonfly = callPackage ../development/python-modules/dragonfly { };
 
+  dragonmapper = callPackage ../development/python-modules/dragonmapper { };
+
   dramatiq = callPackage ../development/python-modules/dramatiq { };
 
   drawille = callPackage ../development/python-modules/drawille { };
