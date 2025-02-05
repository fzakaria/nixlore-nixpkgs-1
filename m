From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 57/96] python313Packages.onedrive-personal-sdk: init at 0.0.8
Date: Wed, 05 Feb 2025 19:51:36 +0000
Message-ID: <379685.patch.4f10062f19e1@nixpkgs.nixlore.dev>
In-Reply-To: <379685@nixpkgs.nixlore.dev>
References: <379685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379685/commits/4f10062f19e1ce4764039b37bc209b5525975fcf
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../onedrive-personal-sdk/default.nix         | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/onedrive-personal-sdk/default.nix

diff --git a/pkgs/development/python-modules/onedrive-personal-sdk/default.nix b/pkgs/development/python-modules/onedrive-personal-sdk/default.nix
new file mode 100644
index 000000000000..ef227f1b993c
--- /dev/null
+++ b/pkgs/development/python-modules/onedrive-personal-sdk/default.nix
@@ -0,0 +1,41 @@
+{
+  aiohttp,
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  mashumaro,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "onedrive-personal-sdk";
+  version = "0.0.8";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "zweckj";
+    repo = "onedrive-personal-sdk";
+    tag = "v${version}";
+    hash = "sha256-sA+1yqRcx7WUJFuMIIuPQm7ggVbrlSCufqq0jyhDDdA=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohttp
+    mashumaro
+  ];
+
+  pythonImportsCheck = [ "onedrive_personal_sdk" ];
+
+  # upstream has no tests
+  doCheck = false;
+
+  meta = {
+    changelog = "https://github.com/zweckj/onedrive-personal-sdk/releases/tag/${src.tag}";
+    description = "Package to interact with the Microsoft Graph API for personal OneDrives";
+    homepage = "https://github.com/zweckj/onedrive-personal-sdk";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f6db65585d85..a18a988df924 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9688,6 +9688,8 @@ self: super: with self; {
 
   onecache = callPackage ../development/python-modules/onecache { };
 
+  onedrive-personal-sdk = callPackage ../development/python-modules/onedrive-personal-sdk { };
+
   onetimepass = callPackage ../development/python-modules/onetimepass { };
 
   onigurumacffi = callPackage ../development/python-modules/onigurumacffi { };
