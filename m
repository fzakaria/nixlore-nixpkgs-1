From: "tahanonu" <tochipreciousahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.autojinja: init at 1.14.1
Date: Mon, 19 Aug 2024 13:19:12 +0000
Message-ID: <335811.patch.aa83e8ec4a5f@nixpkgs.nixlore.dev>
In-Reply-To: <335811@nixpkgs.nixlore.dev>
References: <335811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335811/commits/aa83e8ec4a5f8a56d746e3b2df4ce31ee68c6012
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release: https://github.com/ldflo/autojinja/releases/tag/v1.14.1

Co-authored-by: OTABI Tomoya <tomoya.otabi@gmail.com>
---
 .../python-modules/autojinja/default.nix      | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/autojinja/default.nix

diff --git a/pkgs/development/python-modules/autojinja/default.nix b/pkgs/development/python-modules/autojinja/default.nix
new file mode 100644
index 000000000000..710a3218f90e
--- /dev/null
+++ b/pkgs/development/python-modules/autojinja/default.nix
@@ -0,0 +1,47 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  jinja2,
+  lib,
+  pytestCheckHook,
+  setuptools,
+  tox,
+  twine,
+}:
+
+buildPythonPackage rec {
+  pname = "autojinja";
+  version = "1.14.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ldflo";
+    repo = "autojinja";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-D+p1EWvtHkOckKwoorQkKWOdpz/PYwYI6V1YzIG+MpU=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ jinja2 ];
+
+  disabledTests = [
+    # testing for script.py when actually executing the autojinja
+    # https://github.com/ldflo/autojinja/blob/main/docs/doc_autojinja.md#executable
+    "test_main"
+    # involving Windows testing on C:/ path.
+    "test_path"
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "autojinja" ];
+
+  meta = {
+    description = "Content generation with Jinja templates in between comments";
+    homepage = "https://github.com/ldflo/autojinja";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ tochiaha ];
+    mainProgram = "autojinja";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d0625948c0b7..5561be773cd0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1019,6 +1019,8 @@ self: super: with self; {
 
   autoit-ripper = callPackage ../development/python-modules/autoit-ripper { };
 
+  autojinja = callPackage ../development/python-modules/autojinja { };
+
   autologging = callPackage ../development/python-modules/autologging { };
 
   automat = callPackage ../development/python-modules/automat { };
