From: "Devin Droddy" <devin.droddy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.lxns: init at 0.1.0
Date: Tue, 14 Jan 2025 17:41:46 +0000
Message-ID: <373790.patch.6c5cd25f8737@nixpkgs.nixlore.dev>
In-Reply-To: <373790@nixpkgs.nixlore.dev>
References: <373790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373790/commits/6c5cd25f8737c4fe438de699ee63f822cf0883b1
X-GitHub-Login: justDeeevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lxns/default.nix           | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/lxns/default.nix

diff --git a/pkgs/development/python-modules/lxns/default.nix b/pkgs/development/python-modules/lxns/default.nix
new file mode 100644
index 000000000000..e14536f6e27e
--- /dev/null
+++ b/pkgs/development/python-modules/lxns/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  meson-python,
+}:
+
+buildPythonPackage rec {
+  pname = "lxns";
+  version = "0.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "igo95862";
+    repo = "python-lxns";
+    rev = version;
+    hash = "sha256-O7B2Do+b70i00HDxWgIV1yuNIx5lmpoZmHeA6yS2nLY=";
+  };
+
+  build-system = [
+    meson-python
+  ];
+
+  pythonImportsCheck = [
+    "lxns"
+  ];
+
+  meta = {
+    description = "Python library to control Linux kernel namespaces";
+    homepage = "https://github.com/igo95862/python-lxns";
+    changelog = "https://github.com/igo95862/python-lxns/blob/${src.rev}/CHANGELOG.md";
+    license = with lib.licenses; [
+      mit
+      mpl20
+    ];
+    maintainers = with lib.maintainers; [ justdeeevin ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f8d7e894227f..635f8104f912 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8898,6 +8898,8 @@ self: super: with self; {
 
   lxml-stubs = callPackage ../development/python-modules/lxml-stubs { };
 
+  lxns = callPackage ../development/python-modules/lxns { };
+
   lyricwikia = callPackage ../development/python-modules/lyricwikia { };
 
   lz4 = callPackage ../development/python-modules/lz4 { };
