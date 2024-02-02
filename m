From: "Yoann Beaugnon" <yoann@beaugnon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.uhashring: init at 2.3
Date: Fri, 02 Feb 2024 17:54:20 +0000
Message-ID: <285853.patch.c0214e296a90@nixpkgs.nixlore.dev>
In-Reply-To: <285853@nixpkgs.nixlore.dev>
References: <285853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285853/commits/c0214e296a908173a08e228133df104b63bf355c
X-GitHub-Login: YBeaugnon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/uhashring/default.nix      | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/uhashring/default.nix

diff --git a/pkgs/development/python-modules/uhashring/default.nix b/pkgs/development/python-modules/uhashring/default.nix
new file mode 100644
index 000000000000..67db85568748
--- /dev/null
+++ b/pkgs/development/python-modules/uhashring/default.nix
@@ -0,0 +1,29 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, hatchling
+, pytestCheckHook
+, python-memcached }:
+
+buildPythonPackage rec {
+  pname = "uhashring";
+  version = "2.3";
+  pyproject = true;
+
+  # Pypi source release is missing some files, so we use github release instead.
+  src = fetchFromGitHub {
+    owner =  "ultrabug";
+    repo = pname;
+    rev = version;
+    hash = "sha256-q3yOEORurxHm/TRwNwWNPUPl97b/20z0Md962ezBjKU=";
+  };
+
+  nativeBuildInputs = [
+    hatchling
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    python-memcached
+  ];
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f06c38f06d89..1e56ce6eb911 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15681,6 +15681,8 @@ self: super: with self; {
     inherit (pkgs.darwin.apple_sdk.frameworks) ApplicationServices;
   };
 
+  uhashring = callPackage ../development/python-modules/uhashring { };
+
   uhi = callPackage ../development/python-modules/uhi { };
 
   ujson = callPackage ../development/python-modules/ujson { };
