From: "Andrei Lapshin" <alapshin@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] python3Packages.beancount: 2.3.6 -> 3.1.0
Date: Mon, 06 Jan 2025 20:10:24 +0000
Message-ID: <371541.patch.cc354c451cb9@nixpkgs.nixlore.dev>
In-Reply-To: <371541@nixpkgs.nixlore.dev>
References: <371541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371541/commits/cc354c451cb9ad2ddd51af166f0f887a1b39f91f
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2505.section.md   |  2 +
 .../python-modules/beancount/default.nix      | 68 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/python-packages.nix            |  2 +
 4 files changed, 74 insertions(+)
 create mode 100644 pkgs/development/python-modules/beancount/default.nix

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index 4d7306ddf87e..3a6b698fde2a 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -175,6 +175,8 @@
 
 - `ast-grep` remove `sg` command to prevent conflict with `sg` command from shadow-utils. If you need legacy sg command compatibility with old code, you can use `ast-grep.override { enableLegacySg = true; }`
 
+- `python3Packages.beancount` was updated to 3.1.0. Previous major version remains available as `python3Packages.beancount_2`.
+
 - `binwalk` was updated to 3.1.0, which has been rewritten in rust. The python module is no longer available.
   See the release notes of [3.1.0](https://github.com/ReFirmLabs/binwalk/releases/tag/v3.1.0) for more information.
 
diff --git a/pkgs/development/python-modules/beancount/default.nix b/pkgs/development/python-modules/beancount/default.nix
new file mode 100644
index 000000000000..55671d7d987b
--- /dev/null
+++ b/pkgs/development/python-modules/beancount/default.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  bison,
+  buildPythonPackage,
+  click,
+  fetchFromGitHub,
+  flex,
+  gnupg,
+  meson,
+  meson-python,
+  pytestCheckHook,
+  python-dateutil,
+  regex,
+}:
+
+buildPythonPackage rec {
+  version = "3.1.0";
+  pname = "beancount";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "beancount";
+    repo = "beancount";
+    tag = version;
+    hash = "sha256-ogjBW/NGlMmhYlzcx3EWWoVi+OOEv2Wm49tzwMiNb8A=";
+  };
+
+  build-system = [
+    meson
+    meson-python
+  ];
+
+  dependencies = [
+    click
+    python-dateutil
+    regex
+  ];
+
+  nativeBuildInputs = [
+    bison
+    flex
+  ];
+
+  nativeCheckInputs = [
+    gnupg
+    pytestCheckHook
+  ];
+
+  preCheck = ''
+    # avoid local paths, relative imports wont resolve correctly
+    mv beancount tests
+  '';
+
+  pythonImportsCheck = [ "beancount" ];
+
+  meta = {
+    homepage = "https://github.com/beancount/beancount";
+    changelog = "https://github.com/beancount/beancount/releases/tag/${src.tag}";
+    description = "Double-entry bookkeeping computer language";
+    longDescription = ''
+      A double-entry bookkeeping computer language that lets you define
+      financial transaction records in a text file, read them in memory,
+      generate a variety of reports from them, and provides a web interface.
+    '';
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ alapshin ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6407c830ebb5..1daec538945e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15944,6 +15944,8 @@ with pkgs;
 
   samplv1 = libsForQt5.callPackage ../applications/audio/samplv1 { };
 
+  beancount = with python3.pkgs; toPythonApplication beancount;
+
   beancount_2 = with python3.pkgs; toPythonApplication beancount_2;
 
   beancount-black = with python3.pkgs; toPythonApplication beancount-black;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 05e856b4a598..531d9ccbf3aa 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1587,6 +1587,8 @@ self: super: with self; {
 
   before-after = callPackage ../development/python-modules/before-after { };
 
+  beancount = callPackage ../development/python-modules/beancount { };
+
   beancount_2 = callPackage ../development/python-modules/beancount/2.nix { };
 
   beancount-black = callPackage ../development/python-modules/beancount-black { };
