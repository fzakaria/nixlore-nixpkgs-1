From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.gramps-ql: init at 0.4.0
Date: Wed, 18 Jun 2025 11:18:24 +0000
Message-ID: <417806.patch.460f7b58afd6@nixpkgs.nixlore.dev>
In-Reply-To: <417806@nixpkgs.nixlore.dev>
References: <417806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417806/commits/460f7b58afd6132c6a292cfb4fac15ed8e5583d4
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gramps-ql/default.nix      | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/gramps-ql/default.nix

diff --git a/pkgs/development/python-modules/gramps-ql/default.nix b/pkgs/development/python-modules/gramps-ql/default.nix
new file mode 100644
index 000000000000..15124f408820
--- /dev/null
+++ b/pkgs/development/python-modules/gramps-ql/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  setuptools,
+  setuptools-scm,
+
+  gramps,
+  pyparsing,
+
+  pytestCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage rec {
+  pname = "gramps-ql";
+  version = "0.4.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "DavidMStraub";
+    repo = "gramps-ql";
+    tag = "v${version}";
+    hash = "sha256-PdPkvZnEoe3xUt3xFmBu7cZEt609mNcADzpTHQ5jDtA=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    gramps
+    pyparsing
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  pythonImportsCheck = [
+    "gramps_ql"
+  ];
+
+  meta = {
+    description = "Library to filter Gramps database objects by a query syntax";
+    homepage = "https://github.com/DavidMStraub/gramps-ql";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ tomasajt ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 285582c66298..235e6b9221ab 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6193,6 +6193,8 @@ self: super: with self; {
 
   gramps = callPackage ../development/python-modules/gramps { };
 
+  gramps-ql = callPackage ../development/python-modules/gramps-ql { };
+
   grandalf = callPackage ../development/python-modules/grandalf { };
 
   granian = callPackage ../development/python-modules/granian { };
