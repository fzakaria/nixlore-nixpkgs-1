From: "Dalton Caron" <dpcaron99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] python-coinmarketcap: init at 0.6
Date: Sun, 13 Apr 2025 23:27:34 +0000
Message-ID: <398465.patch.1d0f040a74e5@nixpkgs.nixlore.dev>
In-Reply-To: <398465@nixpkgs.nixlore.dev>
References: <398465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398465/commits/1d0f040a74e52ad61e61e40fc0a73cd820fc041c
X-GitHub-Login: Dolphindalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix fmt
---
 .../python-coinmarketcap/default.nix          | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-coinmarketcap/default.nix

diff --git a/pkgs/development/python-modules/python-coinmarketcap/default.nix b/pkgs/development/python-modules/python-coinmarketcap/default.nix
new file mode 100644
index 000000000000..88d2e82db11f
--- /dev/null
+++ b/pkgs/development/python-modules/python-coinmarketcap/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  requests,
+}:
+
+buildPythonPackage rec {
+  pname = "python-coinmarketcap";
+  version = "0.6";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "rsz44";
+    repo = "python-coinmarketcap";
+    rev = "de069d55d7cc5eea9cd194b47d4609c4846d59d1";
+    hash = "sha256-FQIfDV7O3z5S2HGKi2k8NPsvkAS66rsueggoSAGvbVU=";
+  };
+
+  dependencies = [
+    requests
+  ];
+
+  pythonImportsCheck = [
+    "coinmarketcapapi"
+  ];
+
+  meta = with lib; {
+    description = "Python package to wrap the CoinMarketCap API";
+    homepage = "https://github.com/rsz44/python-coinmarketcap";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ dolphindalt ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index da755bfe25b7..b19d815175c9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13817,6 +13817,8 @@ self: super: with self; {
 
   python-codon-tables = callPackage ../development/python-modules/python-codon-tables { };
 
+  python-coinmarketcap = callPackage ../development/python-modules/python-coinmarketcap { };
+
   python-constraint = callPackage ../development/python-modules/python-constraint { };
 
   python-creole = callPackage ../development/python-modules/python-creole { };
