From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.eheimdigital: init at 1.0.3
Date: Thu, 09 Jan 2025 15:23:23 +0000
Message-ID: <372404.patch.754c1a1526d6@nixpkgs.nixlore.dev>
In-Reply-To: <372404@nixpkgs.nixlore.dev>
References: <372404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372404/commits/754c1a1526d6faa17fbd048f39f3c4bd5dc34173
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/eheimdigital/default.nix   | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/eheimdigital/default.nix

diff --git a/pkgs/development/python-modules/eheimdigital/default.nix b/pkgs/development/python-modules/eheimdigital/default.nix
new file mode 100644
index 000000000000..a7c806ff9a9f
--- /dev/null
+++ b/pkgs/development/python-modules/eheimdigital/default.nix
@@ -0,0 +1,41 @@
+{
+  aiohttp,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  lib,
+  yarl,
+}:
+
+buildPythonPackage rec {
+  pname = "eheimdigital";
+  version = "1.0.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "autinerd";
+    repo = "eheimdigital";
+    tag = version;
+    hash = "sha256-oWMlQIj8q2UVpW0xyPnoblT+ryHwCn9PCk2vugXyh2c=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    aiohttp
+    yarl
+  ];
+
+  pythonImportsCheck = [ "eheimdigital" ];
+
+  # upstream tests are dysfunctional
+  doCheck = false;
+
+  meta = {
+    changelog = "https://github.com/autinerd/eheimdigital/releases/tag/${src.tag}";
+    description = "Offers a Python API for the EHEIM Digital smart aquarium devices";
+    homepage = "https://github.com/autinerd/eheimdigital";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index abec685be849..264e6522543b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4078,6 +4078,8 @@ self: super: with self; {
 
   eggdeps = callPackage ../development/python-modules/eggdeps { };
 
+  eheimdigital = callPackage ../development/python-modules/eheimdigital { };
+
   eigenpy = callPackage ../development/python-modules/eigenpy { };
 
   einops = callPackage ../development/python-modules/einops { };
