From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.keeper-secrets-manager-core: init at 18.0.0
Date: Fri, 11 Dec 2026 13:54:31 +0000
Message-ID: <600809.patch.9c80fb802f21@nixpkgs.nixlore.dev>
In-Reply-To: <600809@nixpkgs.nixlore.dev>
References: <600809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600809/commits/9c80fb802f21acfb976e386f736f3ea9230b872b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Keeper-Security/secrets-manager

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
(cherry picked from commit e392acf75dad6f8b9b74e5cafc3e97e754887ff1)
---
 .../keeper-secrets-manager-core/default.nix   | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/keeper-secrets-manager-core/default.nix

diff --git a/pkgs/development/python-modules/keeper-secrets-manager-core/default.nix b/pkgs/development/python-modules/keeper-secrets-manager-core/default.nix
new file mode 100644
index 000000000000..c538d7d803cd
--- /dev/null
+++ b/pkgs/development/python-modules/keeper-secrets-manager-core/default.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildPythonPackage,
+  certifi,
+  cryptography,
+  fetchFromGitHub,
+  idna,
+  nix-update-script,
+  pytestCheckHook,
+  requests,
+  setuptools,
+  urllib3,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "keeper-secrets-manager-core";
+  version = "18.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Keeper-Security";
+    repo = "secrets-manager";
+    tag = "python-sdk-v${finalAttrs.version}";
+    hash = "sha256-Yz0wv3X0F65vDRvIuQbLn1gVJnZI30t+ctPqxCNoIzA=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/sdk/python/core";
+
+  build-system = [ setuptools ];
+
+  pythonRelaxDeps = [ "urllib3" ];
+
+  dependencies = [
+    certifi
+    cryptography
+    idna
+    requests
+    urllib3
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "keeper_secrets_manager_core" ];
+
+  # the monorepo also tags the other SDKs
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=python-sdk-v(.*)" ];
+  };
+
+  meta = {
+    description = "Python SDK for Keeper Secrets Manager";
+    homepage = "https://github.com/Keeper-Security/secrets-manager";
+    changelog = "https://github.com/Keeper-Security/secrets-manager/releases/tag/python-sdk-v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bf751e9796b8..bdd7b24843fb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9304,6 +9304,10 @@ self: super: with self; {
     inherit (pkgs) zstd;
   };
 
+  keeper-secrets-manager-core =
+    callPackage ../development/python-modules/keeper-secrets-manager-core
+      { };
+
   keepkey = callPackage ../development/python-modules/keepkey { };
 
   kegtron-ble = callPackage ../development/python-modules/kegtron-ble { };
