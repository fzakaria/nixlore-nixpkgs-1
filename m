From: "countingbeeps" <gamedungeon@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python312Packages.libsast: init at 3.1.6
Date: Sun, 08 Dec 2024 01:58:30 +0000
Message-ID: <363017.patch.bb57c3fc8b80@nixpkgs.nixlore.dev>
In-Reply-To: <363017@nixpkgs.nixlore.dev>
References: <363017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363017/commits/bb57c3fc8b80909f976f85569c9d141254d83a52
X-GitHub-Login: GameDungeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/libsast/default.nix        | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/libsast/default.nix

diff --git a/pkgs/development/python-modules/libsast/default.nix b/pkgs/development/python-modules/libsast/default.nix
new file mode 100644
index 000000000000..7956ac215a53
--- /dev/null
+++ b/pkgs/development/python-modules/libsast/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  poetry-core,
+  pytestCheckHook,
+
+  semgrep,
+
+  requests,
+  pyyaml,
+  billiard,
+}:
+
+buildPythonPackage rec {
+  pname = "libsast";
+  version = "3.1.6";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ajinabraham";
+    repo = "libsast";
+    rev = "refs/tags/${version}";
+    hash = "sha256-A02VcSgd58m7ZomvAz0TBEe8hRZhx29jAjYl48fwPKg=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    requests
+    pyyaml
+    billiard
+  ];
+
+  pythonImportsCheck = [ "libsast" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+
+    semgrep
+  ];
+
+  # These require an internet connection
+  disabledTests = [
+    "test_load_url"
+    "test_semgrep"
+  ];
+
+  meta = {
+    description = "Generic SAST for Security Engineers. Powered by regex based pattern matcher and semantic aware semgrep";
+    homepage = "https://github.com/ajinabraham/libsast";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = with lib.maintainers; [ gamedungeon ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d9f5481afd34..2ffbf9c44f0a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7564,6 +7564,8 @@ self: super: with self; {
     inherit (pkgs) libsass;
   };
 
+  libsast = callPackage ../development/python-modules/libsast { };
+
   libsavitar = callPackage ../development/python-modules/libsavitar { };
 
   libsbml = toPythonModule (pkgs.libsbml.override {
