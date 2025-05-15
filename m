From: "themadbit" <marktanui75@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.oldmemo: init at 1.1.0
Date: Thu, 15 May 2025 18:37:12 +0000
Message-ID: <407423.patch.0ff91555fb57@nixpkgs.nixlore.dev>
In-Reply-To: <407423@nixpkgs.nixlore.dev>
References: <407423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407423/commits/0ff91555fb570c2f5a7676a95bb125adc4e5ce4d
X-GitHub-Login: themadbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/oldmemo/default.nix        | 60 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/development/python-modules/oldmemo/default.nix

diff --git a/pkgs/development/python-modules/oldmemo/default.nix b/pkgs/development/python-modules/oldmemo/default.nix
new file mode 100644
index 000000000000..cb1eb2f29008
--- /dev/null
+++ b/pkgs/development/python-modules/oldmemo/default.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  setuptools,
+
+  typing-extensions,
+  xeddsa,
+  doubleratchet,
+  omemo,
+  x3dh,
+  cryptography,
+  protobuf,
+
+  xmlschema,
+}:
+
+buildPythonPackage rec {
+  pname = "oldmemo";
+  version = "1.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Syndace";
+    repo = "python-oldmemo";
+    tag = "v${version}";
+    hash = "sha256-iAsp42VcGsf3Nhk0I97Wi3SlpLxcA6BkVaFm1yY0HrY=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    typing-extensions
+    xeddsa
+    doubleratchet
+    omemo
+    x3dh
+    cryptography
+    protobuf
+  ];
+
+  optional-dependencies.xml = [
+    xmlschema
+  ];
+
+  pythonImportsCheck = [
+    "oldmemo"
+  ];
+
+  meta = {
+    description = "Backend implementation of the `eu.siacs.conversations.axolotl` namespace for python-omemo";
+    homepage = "https://github.com/Syndace/python-oldmemo";
+    changelog = "https://github.com/Syndace/python-oldmemo/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ themadbit ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cf5d85146430..aa304b136d90 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10629,6 +10629,8 @@ self: super: with self; {
 
   oldest-supported-numpy = callPackage ../development/python-modules/oldest-supported-numpy { };
 
+  oldmemo = callPackage ../development/python-modules/oldmemo { };
+
   olefile = callPackage ../development/python-modules/olefile { };
 
   oletools = callPackage ../development/python-modules/oletools { };
