From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python313Packages.standard-pipes: init at 3.13.0
Date: Fri, 17 Jan 2025 22:57:25 +0000
Message-ID: <374665.patch.f68436411d17@nixpkgs.nixlore.dev>
In-Reply-To: <374665@nixpkgs.nixlore.dev>
References: <374665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374665/commits/f68436411d17d9741aca6986b6bbc2733eac4ba3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/standard-pipes/default.nix | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/standard-pipes/default.nix

diff --git a/pkgs/development/python-modules/standard-pipes/default.nix b/pkgs/development/python-modules/standard-pipes/default.nix
new file mode 100644
index 000000000000..aa555ee5d2ad
--- /dev/null
+++ b/pkgs/development/python-modules/standard-pipes/default.nix
@@ -0,0 +1,35 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "standard-pipes";
+  version = "3.13.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "youknowone";
+    repo = "python-deadlib";
+    tag = "v${version}";
+    hash = "sha256-vhGFTd1yXL4Frqli5D1GwOatwByDjvcP8sxgkdu6Jqg=";
+  };
+
+  sourceRoot = "${src.name}/pipes";
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "pipes" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  meta = {
+    description = "Standard library pipes redistribution";
+    homepage = "https://github.com/youknowone/python-deadlib/tree/main/pipes";
+    license = lib.licenses.psfl;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1b63969a5d24..0082aa09b97a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15568,6 +15568,8 @@ self: super: with self; {
 
   standard-imghdr = if pythonAtLeast "3.13" then callPackage ../development/python-modules/standard-imghdr { } else null;
 
+  standard-pipes = if pythonAtLeast "3.13" then callPackage ../development/python-modules/standard-pipes { } else null;
+
   standard-telnetlib = if pythonAtLeast "3.13" then callPackage ../development/python-modules/standard-telnetlib { } else null;
 
   stone = callPackage ../development/python-modules/stone { };
