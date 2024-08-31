From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.reflex-chakra: init at 0.5.10
Date: Sat, 31 Aug 2024 15:42:52 +0000
Message-ID: <338645.patch.61239130a5d2@nixpkgs.nixlore.dev>
In-Reply-To: <338645@nixpkgs.nixlore.dev>
References: <338645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338645/commits/61239130a5d2fad81fe5de8e38bf9c52f31d2033
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Chakra Implementation in Reflex

https://github.com/reflex-dev/reflex-chakra
---
 .../python-modules/reflex-chakra/default.nix  | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/reflex-chakra/default.nix

diff --git a/pkgs/development/python-modules/reflex-chakra/default.nix b/pkgs/development/python-modules/reflex-chakra/default.nix
new file mode 100644
index 000000000000..5e0e34f8923c
--- /dev/null
+++ b/pkgs/development/python-modules/reflex-chakra/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  pythonOlder,
+}:
+
+buildPythonPackage rec {
+  pname = "reflex-chakra";
+  version = "0.5.10";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "reflex-dev";
+    repo = "reflex-chakra";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-EEU2BdkAJ3jPGMUCfXprUIGTXRbOK+uFtoWmjrBsclY=";
+  };
+
+  pythonRemoveDeps = [
+    # Circular dependency
+    "reflex"
+  ];
+
+  build-system = [ poetry-core ];
+
+  # pythonImportsCheck = [ "reflex_chakra" ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Chakra Implementation in Reflex";
+    homepage = "https://github.com/reflex-dev/reflex-chakra";
+    changelog = "https://github.com/reflex-dev/reflex-chakra/releases/tag/v${version}";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1d957734bd69..aaf89ff41886 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13664,6 +13664,8 @@ self: super: with self; {
 
   reflex = callPackage ../development/python-modules/reflex { };
 
+  reflex-chakra = callPackage ../development/python-modules/reflex-chakra { };
+
   reflex-hosting-cli = callPackage ../development/python-modules/reflex-hosting-cli { };
 
   reflink = callPackage ../development/python-modules/reflink { };
