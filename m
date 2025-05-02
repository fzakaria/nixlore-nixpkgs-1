From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] python313Packages.imeon-inverter-api: init at 0.3.12
Date: Fri, 02 May 2025 15:56:14 +0000
Message-ID: <403659.patch.ba4bfd7dbe95@nixpkgs.nixlore.dev>
In-Reply-To: <403659@nixpkgs.nixlore.dev>
References: <403659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403659/commits/ba4bfd7dbe959caa4874216d48fb75d4da50d8ad
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../imeon-inverter-api/default.nix            | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/imeon-inverter-api/default.nix

diff --git a/pkgs/development/python-modules/imeon-inverter-api/default.nix b/pkgs/development/python-modules/imeon-inverter-api/default.nix
new file mode 100644
index 000000000000..49b34c34d9f7
--- /dev/null
+++ b/pkgs/development/python-modules/imeon-inverter-api/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pdm-pep517,
+  aiohttp,
+  async-timeout,
+}:
+
+buildPythonPackage rec {
+  pname = "imeon-inverter-api";
+  version = "0.3.12";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Imeon-Inverters-for-Home-Assistant";
+    repo = "inverter-api";
+    tag = version;
+    hash = "sha256-creGva8ZC20yfgjO4XhvXerGuhVnXbshUvoexxjSHFU=";
+  };
+
+  build-system = [ pdm-pep517 ];
+
+  dependencies = [
+    aiohttp
+    async-timeout
+  ];
+
+  pythonImportsCheck = [ "imeon_inverter_api" ];
+
+  # upstream has no tests
+  doCheck = false;
+
+  meta = {
+    changelog = "https://github.com/Imeon-Inverters-for-Home-Assistant/inverter-api/releases/tag/${src.tag}";
+    description = "Standalone API to collect data from the Imeon Energy Inverters that uses HTTP POST/GET";
+    homepage = "https://github.com/Imeon-Inverters-for-Home-Assistant/inverter-api";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1df25bc30548..b6e86fbb6c43 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6652,6 +6652,8 @@ self: super: with self; {
 
   imbalanced-learn = callPackage ../development/python-modules/imbalanced-learn { };
 
+  imeon-inverter-api = callPackage ../development/python-modules/imeon-inverter-api { };
+
   img2pdf = callPackage ../development/python-modules/img2pdf { };
 
   imgcat = callPackage ../development/python-modules/imgcat { };
