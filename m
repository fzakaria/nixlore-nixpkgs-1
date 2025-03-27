From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python313Packages.python-oxmsg: init at 0.0.2
Date: Thu, 27 Mar 2025 16:15:28 +0000
Message-ID: <393767.patch.3022018782b2@nixpkgs.nixlore.dev>
In-Reply-To: <393767@nixpkgs.nixlore.dev>
References: <393767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393767/commits/3022018782b256349c80fe97fe5b7403a76e8e71
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-oxmsg/default.nix   | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-oxmsg/default.nix

diff --git a/pkgs/development/python-modules/python-oxmsg/default.nix b/pkgs/development/python-modules/python-oxmsg/default.nix
new file mode 100644
index 000000000000..c98197e82918
--- /dev/null
+++ b/pkgs/development/python-modules/python-oxmsg/default.nix
@@ -0,0 +1,46 @@
+{
+  buildPythonPackage,
+  click,
+  fetchFromGitHub,
+  lib,
+  olefile,
+  pytestCheckHook,
+  setuptools,
+  typing-extensions,
+}:
+
+buildPythonPackage rec {
+  pname = "python-oxmsg";
+  version = "0.0.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "scanny";
+    repo = "python-oxmsg";
+    tag = "v${version}";
+    hash = "sha256-ramM27+SylBeJyb3kkRm1xn3qAefiLuBOvI/iucK2wM=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    click
+    olefile
+    typing-extensions
+  ];
+
+  pythonImportsCheck = [ "oxmsg" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    changelog = "https://github.com/scanny/python-oxmsg/blob/${src.tag}/CHANGELOG.md";
+    description = "Extract attachments from Outlook .msg files";
+    homepage = "https://github.com/scanny/python-oxmsg";
+    license = lib.licenses.mit;
+    mainProgram = "oxmsg";
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ab274c0e878f..157a1d79c181 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14703,6 +14703,8 @@ self: super: with self; {
 
   python-owasp-zap-v2-4 = callPackage ../development/python-modules/python-owasp-zap-v2-4 { };
 
+  python-oxmsg = callPackage ../development/python-modules/python-oxmsg { };
+
   python-packer = callPackage ../development/python-modules/python-packer { };
 
   python-pae = callPackage ../development/python-modules/python-pae { };
