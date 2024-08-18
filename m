From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.hanzidentifier: init at 1.2.0
Date: Sun, 18 Aug 2024 05:23:15 +0000
Message-ID: <335514.patch.c6f839f35b69@nixpkgs.nixlore.dev>
In-Reply-To: <335514@nixpkgs.nixlore.dev>
References: <335514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335514/commits/c6f839f35b6968080e252b2a3ac623dda612c5f9
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/hanzidentifier/default.nix | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/hanzidentifier/default.nix

diff --git a/pkgs/development/python-modules/hanzidentifier/default.nix b/pkgs/development/python-modules/hanzidentifier/default.nix
new file mode 100644
index 000000000000..93021ac6addb
--- /dev/null
+++ b/pkgs/development/python-modules/hanzidentifier/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  unittestCheckHook,
+  zhon,
+}:
+
+buildPythonPackage rec {
+  pname = "hanzidentifier";
+  version = "1.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "tsroten";
+    repo = "hanzidentifier";
+    tag = "v${version}";
+    hash = "sha256-TVS21zy5UR+tGgVRB6eUguy2PGgruxbc+QR0DYUWl4w=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [ zhon ];
+
+  nativeCheckInputs = [ unittestCheckHook ];
+
+  pythonImportsCheck = [ "hanzidentifier" ];
+
+  meta = {
+    description = "A Python module that identifies Chinese text as being Simplified or Traditional";
+    homepage = "https://github.com/tsroten/hanzidentifier";
+    changelog = "https://github.com/tsroten/hanzidentifier/blob/${src.rev}/CHANGES.rst";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ShamrockLee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1638f886f3da..564d5cd3796d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5870,6 +5870,8 @@ self: super: with self; {
 
   handy-archives = callPackage ../development/python-modules/handy-archives { };
 
+  hanzidentifier = callPackage ../development/python-modules/hanzidentifier { };
+
   hap-python = callPackage ../development/python-modules/hap-python { };
 
   harlequin-bigquery = callPackage ../development/python-modules/harlequin-bigquery { };
