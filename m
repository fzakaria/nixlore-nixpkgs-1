From: "x123" <x123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.fastlite: init at 0.2.0
Date: Thu, 03 Jul 2025 10:07:47 +0000
Message-ID: <422035.patch.2393938a2ec8@nixpkgs.nixlore.dev>
In-Reply-To: <422035@nixpkgs.nixlore.dev>
References: <422035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422035/commits/2393938a2ec8c7a4ee2299accfa348268a67ab78
X-GitHub-Login: x123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fastlite/default.nix       | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/fastlite/default.nix

diff --git a/pkgs/development/python-modules/fastlite/default.nix b/pkgs/development/python-modules/fastlite/default.nix
new file mode 100644
index 000000000000..5dcf01041461
--- /dev/null
+++ b/pkgs/development/python-modules/fastlite/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  nix-update-script,
+
+  fastcore,
+  apswutils,
+}:
+
+buildPythonPackage rec {
+  pname = "fastlite";
+  version = "0.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "AnswerDotAI";
+    repo = "fastlite";
+    rev = version;
+    hash = "sha256-ByP1KuM89WE5te5FAr78Gevq2gjjotQ21B23/xVbdMo=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    fastcore
+    apswutils
+  ];
+
+  pythonImportsCheck = [
+    "fastlite"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A bit of extra usability for sqlite";
+    homepage = "https://github.com/AnswerDotAI/fastlite";
+    changelog = "https://github.com/AnswerDotAI/fastlite/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ x123 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index be7335989d54..dbc919baf9d7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4936,6 +4936,8 @@ self: super: with self; {
 
   fastjsonschema = callPackage ../development/python-modules/fastjsonschema { };
 
+  fastlite = callPackage ../development/python-modules/fastlite { };
+
   fastmcp = callPackage ../development/python-modules/fastmcp { };
 
   fastmri = callPackage ../development/python-modules/fastmri { };
