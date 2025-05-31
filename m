From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python313Packages.msldap-bad: init at 0.5.10
Date: Sat, 31 May 2025 21:19:15 +0000
Message-ID: <412764.patch.f53370b15be6@nixpkgs.nixlore.dev>
In-Reply-To: <412764@nixpkgs.nixlore.dev>
References: <412764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412764/commits/f53370b15be630a6d1d3d440ce2b94512f2bff83
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LDAP library for auditing MS AD

https://github.com/CravateRouge/msldap-bAD
---
 .../python-modules/msldap-bad/default.nix     | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/msldap-bad/default.nix

diff --git a/pkgs/development/python-modules/msldap-bad/default.nix b/pkgs/development/python-modules/msldap-bad/default.nix
new file mode 100644
index 000000000000..f1d2ac94660c
--- /dev/null
+++ b/pkgs/development/python-modules/msldap-bad/default.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  asn1crypto,
+  asyauth-bad,
+  asysocks,
+  buildPythonPackage,
+  fetchFromGitHub,
+  minikerberos-bad,
+  prompt-toolkit,
+  setuptools,
+  tabulate,
+  tqdm,
+  unicrypto,
+  wcwidth,
+  winacl,
+}:
+
+buildPythonPackage rec {
+  pname = "msldap-bad";
+  version = "0.5.10";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "CravateRouge";
+    repo = "msldap-bAD";
+    tag = version;
+    hash = "sha256-CnHXEE1tdIXv+Qb3pS+cNxVtcTOVaq6mrQxu3wr1Xxo=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    asyauth-bad
+    asn1crypto
+    asysocks
+    minikerberos-bad
+    prompt-toolkit
+    tabulate
+    tqdm
+    unicrypto
+    wcwidth
+    winacl
+  ];
+
+  # Module doesn't have tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "msldap" ];
+
+  meta = {
+    description = "LDAP library for auditing MS AD";
+    homepage = "https://github.com/CravateRouge/msldap-bAD";
+    changelog = "https://github.com/CravateRouge/asyauth-bAD/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 36ae8b1b416e..6b9fe50d7f18 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9276,6 +9276,8 @@ self: super: with self; {
 
   msldap = callPackage ../development/python-modules/msldap { };
 
+  msldap-bad = callPackage ../development/python-modules/msldap-bad { };
+
   mslex = callPackage ../development/python-modules/mslex { };
 
   msmart-ng = callPackage ../development/python-modules/msmart-ng { };
