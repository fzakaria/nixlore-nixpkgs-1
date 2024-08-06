From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.ppk2-api: init at 0.9.2
Date: Tue, 06 Aug 2024 12:35:25 +0000
Message-ID: <332716.patch.2a38dd5446a0@nixpkgs.nixlore.dev>
In-Reply-To: <332716@nixpkgs.nixlore.dev>
References: <332716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332716/commits/2a38dd5446a03fb12a90be90a28c3e025055549b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Power Profiling Kit 2 unofficial Python API

https://github.com/IRNAS/ppk2-api-python
---
 .../python-modules/ppk2-api/default.nix       | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/ppk2-api/default.nix

diff --git a/pkgs/development/python-modules/ppk2-api/default.nix b/pkgs/development/python-modules/ppk2-api/default.nix
new file mode 100644
index 000000000000..066cf56c557b
--- /dev/null
+++ b/pkgs/development/python-modules/ppk2-api/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pyserial,
+  pythonOlder,
+}:
+
+buildPythonPackage rec {
+  pname = "ppk2-api";
+  version = "0.9.2";
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
+
+  src = fetchFromGitHub {
+    owner = "IRNAS";
+    repo = "ppk2-api-python";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-fubDFtOXiv2YFYUCOUbuyXs1sHgs0/6ZVK9sAwxQ+Pk=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ pyserial ];
+
+  # Module has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "ppk2_api" ];
+
+  meta = with lib; {
+    description = "Power Profiling Kit 2 unofficial Python API";
+    homepage = "https://github.com/IRNAS/ppk2-api-python";
+    changelog = "https://github.com/IRNAS/ppk2-api-python/releases/tag/v${version}";
+    license = licenses.gpl2Only;
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f22815913e25..3106a67bfb21 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10189,6 +10189,8 @@ self: super: with self; {
 
   ppdeep = callPackage ../development/python-modules/ppdeep { };
 
+  ppk2-api = callPackage ../development/python-modules/ppk2-api { };
+
   private-gpt = callPackage ../development/python-modules/private-gpt { };
 
   prodict = callPackage ../development/python-modules/prodict { };
