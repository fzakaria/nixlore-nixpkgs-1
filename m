From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3.pkgs.pyytlounge: init at 2.1.1
Date: Sat, 21 Sep 2024 21:39:22 +0000
Message-ID: <343585.patch.16f1a1b12c58@nixpkgs.nixlore.dev>
In-Reply-To: <343585@nixpkgs.nixlore.dev>
References: <343585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343585/commits/16f1a1b12c5873498de11b5677ae3a3b61195bec
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyytlounge/default.nix     | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyytlounge/default.nix

diff --git a/pkgs/development/python-modules/pyytlounge/default.nix b/pkgs/development/python-modules/pyytlounge/default.nix
new file mode 100644
index 000000000000..2ec7c3255562
--- /dev/null
+++ b/pkgs/development/python-modules/pyytlounge/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  aiohttp,
+  pytest,
+  pytestCheckHook,
+  pytest-mock,
+  pytest-asyncio,
+}:
+
+buildPythonPackage rec {
+  pname = "pyytlounge";
+  version = "2.1.1";
+
+  src = fetchFromGitHub {
+    owner = "FabioGNR";
+    repo = "pyytlounge";
+    rev = "v${version}";
+    hash = "sha256-0QPa3EzOBv5fuw3FGgmoN4KiC4KHo1Z+Svjcneoe0pc=";
+  };
+
+  pyproject = true;
+
+  doCheck = true;
+
+  build-system = [ hatchling ];
+
+  dependencies = [ aiohttp ];
+
+  nativeCheckInputs = [
+    pytest
+    pytestCheckHook
+    pytest-mock
+    pytest-asyncio
+  ];
+
+  meta = with lib; {
+    description = "Python YouTube Lounge API";
+    homepage = "https://github.com/FabioGNR/pyytlounge";
+    license = licenses.gpl3Only;
+    maintainers = [ maintainers.lukegb ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dc4a98c30ab6..a963b83d6dae 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13123,6 +13123,8 @@ self: super: with self; {
 
   pyyardian = callPackage ../development/python-modules/pyyardian { };
 
+  pyytlounge = callPackage ../development/python-modules/pyytlounge { };
+
   pyzabbix = callPackage ../development/python-modules/pyzabbix { };
 
   pyzerproc = callPackage ../development/python-modules/pyzerproc { };
