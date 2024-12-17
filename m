From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.types-markupsafe: init at 1.1.10
Date: Tue, 17 Dec 2024 20:44:26 +0000
Message-ID: <365989.patch.b63d839856bf@nixpkgs.nixlore.dev>
In-Reply-To: <365989@nixpkgs.nixlore.dev>
References: <365989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365989/commits/b63d839856bfaaf32f9f0ef058b0417f222d11b9
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../types-markupsafe/default.nix              | 30 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/types-markupsafe/default.nix

diff --git a/pkgs/development/python-modules/types-markupsafe/default.nix b/pkgs/development/python-modules/types-markupsafe/default.nix
new file mode 100644
index 000000000000..49af8d021990
--- /dev/null
+++ b/pkgs/development/python-modules/types-markupsafe/default.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "types-markupsafe";
+  version = "1.1.10";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "types-MarkupSafe";
+    inherit version;
+    hash = "sha256-hbOocmg9Aq6jpawqjvWQGTw0QJIDL1hFcof7+OBnEbE=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  meta = {
+    description = "Typing stubs for MarkupSafe";
+    homepage = "https://pypi.org/project/types-markupsafe";
+    changelog = "https://github.com/typeshed-internal/stub_uploader/blob/main/data/changelogs/MarkupSafe.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ nim65s ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7066958e5e22..d168bb834222 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17245,6 +17245,8 @@ self: super: with self; {
 
   types-markdown = callPackage ../development/python-modules/types-markdown { };
 
+  types-markupsafe = callPackage ../development/python-modules/types-markupsafe { };
+
   types-mock = callPackage ../development/python-modules/types-mock { };
 
   types-pillow = callPackage ../development/python-modules/types-pillow { };
