From: "Ellie Frost" <web@stillinbeta.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.karney: init at 1.0.10
Date: Sat, 01 Mar 2025 06:37:00 +0000
Message-ID: <385993.patch.3ff60d72fd35@nixpkgs.nixlore.dev>
In-Reply-To: <385993@nixpkgs.nixlore.dev>
References: <385993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385993/commits/3ff60d72fd3566be889bedf64bdcb8b8999aa4a5
X-GitHub-Login: stillinbeta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../python-modules/karney/default.nix         | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/karney/default.nix

diff --git a/pkgs/development/python-modules/karney/default.nix b/pkgs/development/python-modules/karney/default.nix
new file mode 100644
index 000000000000..218e4af870d3
--- /dev/null
+++ b/pkgs/development/python-modules/karney/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hypothesis,
+  numpy,
+  poetry-core,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "karney";
+  version = "1.0.10";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pbrod";
+    repo = "karney";
+    tag = "v${version}";
+    hash = "sha256-UuHj7fBtWH6+kFsrOQya9odeQ1hR4UdlyXK48G4gH7o=";
+  };
+
+  doCheck = true;
+
+  build-system = [ poetry-core ];
+
+  dependencies = [ numpy ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    hypothesis
+  ];
+
+  pythonImportsCheck = [ "karney" ];
+
+  meta = {
+    changelog = "https://github.com/pbrod/karney/blob/v${version}/CHANGELOG.md";
+    homepage = "https://github.com/pbrod/karney";
+    description = "Provides native Python geodesic calculations";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ stillinbeta ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9263045ae0fa..1f01a4226159 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7014,6 +7014,8 @@ self: super: with self; {
 
   kaptan = callPackage ../development/python-modules/kaptan { };
 
+  karney = callPackage ../development/python-modules/karney { };
+
   karton-asciimagic = callPackage ../development/python-modules/karton-asciimagic { };
 
   karton-autoit-ripper = callPackage ../development/python-modules/karton-autoit-ripper { };
