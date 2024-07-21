From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.voip-utils: init at 0.1.0
Date: Sun, 21 Jul 2024 15:06:22 +0000
Message-ID: <328930.patch.9747c0fc27b2@nixpkgs.nixlore.dev>
In-Reply-To: <328930@nixpkgs.nixlore.dev>
References: <328930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328930/commits/9747c0fc27b2d88f32f7f6ec698f7c65373e5da3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/voip-utils/default.nix     | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/voip-utils/default.nix

diff --git a/pkgs/development/python-modules/voip-utils/default.nix b/pkgs/development/python-modules/voip-utils/default.nix
new file mode 100644
index 000000000000..1799598a2a6b
--- /dev/null
+++ b/pkgs/development/python-modules/voip-utils/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  opuslib,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "voip-utils";
+  version = "0.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "home-assistant-libs";
+    repo = "voip-utils";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-PG4L6KphH9JIZO76cCN8eClFE2CneEIExlXS+x79k3U=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "~=" ">="
+  '';
+
+  build-system = [ setuptools ];
+
+  pythonRelaxDeps = [ "opuslib" ];
+
+  dependencies = [ opuslib ];
+
+  pythonImportsCheck = [ "voip_utils" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  # no tests as of v0.1.0
+  doCheck = false;
+
+  meta = {
+    changelog = "https://github.com/home-assistant-libs/voip-utils/blob/${src.rev}/CHANGELOG.md";
+    description = "Voice over IP Utilities";
+    homepage = "https://github.com/home-assistant-libs/voip-utils";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c0342015c5ae..650b57cff07c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17024,6 +17024,8 @@ self: super: with self; {
 
   vobject = callPackage ../development/python-modules/vobject { };
 
+  voip-utils = callPackage ../development/python-modules/voip-utils { };
+
   volatile = callPackage ../development/python-modules/volatile { };
 
   volkszaehler = callPackage ../development/python-modules/volkszaehler { };
