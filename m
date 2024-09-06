From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.ldap3-bleeding-edge: init at 2.10.1.1337
Date: Fri, 06 Sep 2024 18:57:41 +0000
Message-ID: <340166.patch.c6deee04b556@nixpkgs.nixlore.dev>
In-Reply-To: <340166@nixpkgs.nixlore.dev>
References: <340166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340166/commits/c6deee04b55637f7a91c18514c1cdbce715f8f56
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strictly RFC 4510 conforming LDAP V3 client library (bleeding edge)

https://pypi.org/project/ldap3-bleeding-edge/
---
 .../ldap3-bleeding-edge/default.nix           | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/ldap3-bleeding-edge/default.nix

diff --git a/pkgs/development/python-modules/ldap3-bleeding-edge/default.nix b/pkgs/development/python-modules/ldap3-bleeding-edge/default.nix
new file mode 100644
index 000000000000..23733a9be2fa
--- /dev/null
+++ b/pkgs/development/python-modules/ldap3-bleeding-edge/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  cryptography,
+  fetchPypi,
+  gssapi,
+  pyasn1,
+  pycryptodomex,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "ldap3-bleeding-edge";
+  version = "2.10.1.1337";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "ldap3_bleeding_edge";
+    inherit version;
+    hash = "sha256-j4hzcqwOONol6YqY9Ldz9YphjPmacFoVyqUnMHW1aZk=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    cryptography
+    gssapi
+    pyasn1
+    pycryptodomex
+  ];
+
+  pythonImportsCheck = [ "ldap3" ];
+
+  # Tests require network access
+  doCheck = false;
+
+  meta = {
+    description = "Strictly RFC 4510 conforming LDAP V3 client library (bleeding edge)";
+    homepage = "https://pypi.org/project/ldap3-bleeding-edge/";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 49045d27c5b8..d3157d6ed4a6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6889,6 +6889,8 @@ self: super: with self; {
 
   ldap3 = callPackage ../development/python-modules/ldap3 { };
 
+  ldap3-bleeding-edge = callPackage ../development/python-modules/ldap3-bleeding-edge { };
+
   ldapdomaindump = callPackage ../development/python-modules/ldapdomaindump { };
 
   ldappool = callPackage ../development/python-modules/ldappool { };
