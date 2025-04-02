From: "Artur Manuel" <amad@atl.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.emojis: init at 0.7.0
Date: Wed, 02 Apr 2025 15:51:19 +0000
Message-ID: <395523.patch.d3ad268cd84c@nixpkgs.nixlore.dev>
In-Reply-To: <395523@nixpkgs.nixlore.dev>
References: <395523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395523/commits/d3ad268cd84cd020479ab214d93630c96ad441be
X-GitHub-Login: amadaluzia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/emojis/default.nix         | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/emojis/default.nix

diff --git a/pkgs/development/python-modules/emojis/default.nix b/pkgs/development/python-modules/emojis/default.nix
new file mode 100644
index 000000000000..49e9307b9bff
--- /dev/null
+++ b/pkgs/development/python-modules/emojis/default.nix
@@ -0,0 +1,48 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pythonOlder,
+  unittestCheckHook,
+  pandoc,
+  lib,
+}:
+let
+  version = "0.7.0";
+in
+buildPythonPackage {
+  pname = "emojis";
+  inherit version;
+  pyproject = true;
+
+  build-system = [ setuptools ];
+
+  disabled = pythonOlder "3.4";
+
+  src = fetchFromGitHub {
+    owner = "alexandrevicenzi";
+    repo = "emojis";
+    tag = "v${version}";
+    hash = "sha256-rr/BM39U1j8EL8b/YojclI4h0NnOCdoMlecR/1f9ISg=";
+  };
+
+  nativeBuildInputs = [
+    pandoc
+  ];
+
+  preBuild = ''
+    make pandoc
+  '';
+
+  pythonImportsCheck = [ "emojis" ];
+
+  nativeCheckInputs = [ unittestCheckHook ];
+
+  meta = {
+    description = "Convert emoji names to emoji characters";
+    homepage = "https://github.com/alexandrevicenzi/emojis";
+    changelog = "https://github.com/alexandrevicenzi/emojis/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ amadaluzia ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f1d6ddb041a0..e3fe1bcf66cf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4370,6 +4370,8 @@ self: super: with self; {
 
   emoji = callPackage ../development/python-modules/emoji { };
 
+  emojis = callPackage ../development/python-modules/emojis { };
+
   empty-files = callPackage ../development/python-modules/empty-files { };
 
   empy = callPackage ../development/python-modules/empy { };
