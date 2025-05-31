From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python313Packages.asyauth-bad: init at 0.0.20
Date: Sat, 31 May 2025 21:19:13 +0000
Message-ID: <412764.patch.f39104255ac2@nixpkgs.nixlore.dev>
In-Reply-To: <412764@nixpkgs.nixlore.dev>
References: <412764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412764/commits/f39104255ac26844e5eade062e1143f0e2da5c23
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unified authentication library

https://github.com/CravateRouge/asyauth-bAD
---
 .../python-modules/asyauth-bad/default.nix    | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/asyauth-bad/default.nix

diff --git a/pkgs/development/python-modules/asyauth-bad/default.nix b/pkgs/development/python-modules/asyauth-bad/default.nix
new file mode 100644
index 000000000000..cd435b6780da
--- /dev/null
+++ b/pkgs/development/python-modules/asyauth-bad/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  asn1crypto,
+  asysocks,
+  buildPythonPackage,
+  fetchFromGitHub,
+  minikerberos,
+  setuptools,
+  unicrypto,
+}:
+
+buildPythonPackage rec {
+  pname = "asyauth-bad";
+  version = "0.0.20";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "CravateRouge";
+    repo = "asyauth-bAD";
+    tag = version;
+    hash = "sha256-NX6bvOxA4Y5KRPCIsI+o0cB4dFOXlV89iH7YqNDdaXE=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    asn1crypto
+    asysocks
+    minikerberos
+    unicrypto
+  ];
+
+  # Module doesn't have tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "asyauth" ];
+
+  meta = {
+    description = "Unified authentication library";
+    homepage = "https://github.com/CravateRouge/asyauth-bAD";
+    changelog = "https://github.com/CravateRouge/asyauth-bAD/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2d842511d0b8..36ae8b1b416e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -984,6 +984,8 @@ self: super: with self; {
 
   asyauth = callPackage ../development/python-modules/asyauth { };
 
+  asyauth-bad = callPackage ../development/python-modules/asyauth-bad { };
+
   async-cache = callPackage ../development/python-modules/async-cache { };
 
   async-dns = callPackage ../development/python-modules/async-dns { };
