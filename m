From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python313Packages.minikerberos-bad: init at 0.4.4
Date: Sat, 31 May 2025 21:19:11 +0000
Message-ID: <412764.patch.91dd4ec6a4e2@nixpkgs.nixlore.dev>
In-Reply-To: <412764@nixpkgs.nixlore.dev>
References: <412764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412764/commits/91dd4ec6a4e27f97ad55641fd344452df4d33ea3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kerberos manipulation library in pure Python

https://github.com/CravateRouge/minikerberos-bAD
---
 .../minikerberos-bad/default.nix              | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/minikerberos-bad/default.nix

diff --git a/pkgs/development/python-modules/minikerberos-bad/default.nix b/pkgs/development/python-modules/minikerberos-bad/default.nix
new file mode 100644
index 000000000000..eac7c4251eac
--- /dev/null
+++ b/pkgs/development/python-modules/minikerberos-bad/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  asn1crypto,
+  asysocks,
+  buildPythonPackage,
+  cryptography,
+  fetchFromGitHub,
+  fetchPypi,
+  oscrypto,
+  pythonOlder,
+  setuptools,
+  six,
+  tqdm,
+  unicrypto,
+}:
+
+buildPythonPackage rec {
+  pname = "minikerberos-bad";
+  version = "0.4.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "CravateRouge";
+    repo = "minikerberos-bAD";
+    rev = version;
+    hash = "sha256-pnIn7UOpnCke6voFvOwcONXDd9i/di1lE/57vkg0/0w=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    asn1crypto
+    cryptography
+    asysocks
+    oscrypto
+    six
+    tqdm
+    unicrypto
+  ];
+
+  # Module has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "minikerberos" ];
+
+  meta = {
+    description = "Kerberos manipulation library in pure Python";
+    homepage = "https://github.com/CravateRouge/minikerberos-bAD";
+    changelog = "https://github.com/CravateRouge/minikerberos-bAD/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index daaf98b06d4c..2d842511d0b8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8930,6 +8930,8 @@ self: super: with self; {
 
   minikerberos = callPackage ../development/python-modules/minikerberos { };
 
+  minikerberos-bad = callPackage ../development/python-modules/minikerberos-bad { };
+
   minimal-snowplow-tracker = callPackage ../development/python-modules/minimal-snowplow-tracker { };
 
   minimock = callPackage ../development/python-modules/minimock { };
