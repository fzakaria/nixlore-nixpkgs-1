From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python313Packages.pysecretsocks: init at 0.9.1-unstable-2023-11-04
Date: Sun, 06 Apr 2025 08:43:50 +0000
Message-ID: <396514.patch.af3fb0be19d7@nixpkgs.nixlore.dev>
In-Reply-To: <396514@nixpkgs.nixlore.dev>
References: <396514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396514/commits/af3fb0be19d7f28d919cc671a1a9fb047fe26ab3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Socks server for tunneling a connection over another channel

https://github.com/BC-SECURITY/PySecretSOCKS
---
 .../python-modules/pysecretsocks/default.nix  | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/pysecretsocks/default.nix

diff --git a/pkgs/development/python-modules/pysecretsocks/default.nix b/pkgs/development/python-modules/pysecretsocks/default.nix
new file mode 100644
index 000000000000..2e9a3283c525
--- /dev/null
+++ b/pkgs/development/python-modules/pysecretsocks/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pyasyncore,
+}:
+
+buildPythonPackage rec {
+  pname = "pysecretsocks";
+  version = "0.9.1-unstable-2023-11-04";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "BC-SECURITY";
+    repo = "PySecretSOCKS";
+    rev = "da5be0e48f82097044894247343cef2111f13c7a";
+    hash = "sha256-3jvMVsoKgBN4eRc6hyj7X/uu7NoJvofsbljVcgGfcPc=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ pyasyncore ];
+
+  # Module has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "secretsocks" ];
+
+  meta = {
+    description = "Socks server for tunneling a connection over another channel";
+    homepage = "https://github.com/BC-SECURITY/PySecretSOCKS";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 01783229d96c..9637a509595d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4065,6 +4065,8 @@ self: super: with self; {
 
   donfig = callPackage ../development/python-modules/donfig { };
 
+  donut-shellcode = callPackage ../development/python-modules/donut-shellcode { };
+
   doorbirdpy = callPackage ../development/python-modules/doorbirdpy { };
 
   dopy = callPackage ../development/python-modules/dopy { };
@@ -13168,6 +13170,8 @@ self: super: with self; {
 
   pysearpc = toPythonModule (pkgs.libsearpc.override { python3 = self.python; });
 
+  pysecretsocks = callPackage ../development/python-modules/pysecretsocks { };
+
   pysecuritas = callPackage ../development/python-modules/pysecuritas { };
 
   pysendfile = callPackage ../development/python-modules/pysendfile { };
