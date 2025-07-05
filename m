From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.radixtarget: init at 3.0.0
Date: Sat, 05 Jul 2025 07:08:20 +0000
Message-ID: <422629.patch.d2702bfbc122@nixpkgs.nixlore.dev>
In-Reply-To: <422629@nixpkgs.nixlore.dev>
References: <422629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422629/commits/d2702bfbc122c58f44a95b8b6093ee59adf3ceed
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Radix implementation designed for lookups of IP addresses/networks
and DNS hostnames

https://github.com/blacklanternsecurity/radixtarget
---
 .../python-modules/radixtarget/default.nix    | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/radixtarget/default.nix

diff --git a/pkgs/development/python-modules/radixtarget/default.nix b/pkgs/development/python-modules/radixtarget/default.nix
new file mode 100644
index 000000000000..5ade2268a5ef
--- /dev/null
+++ b/pkgs/development/python-modules/radixtarget/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  poetry-dynamic-versioning,
+}:
+
+buildPythonPackage rec {
+  pname = "radixtarget";
+  version = "3.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "blacklanternsecurity";
+    repo = "radixtarget";
+    rev = "v${version}";
+    hash = "sha256-C7QmiAc8SO7ddfseoGDYkmrkLoxmAGww9MPhBX94ucg=";
+  };
+
+  build-system = [
+    poetry-core
+    poetry-dynamic-versioning
+  ];
+
+  # Module has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "radixtarget" ];
+
+  meta = {
+    description = "Radix implementation designed for lookups of IP addresses/networks and DNS hostnames";
+    homepage = "https://github.com/blacklanternsecurity/radixtarget";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5e6721686eb1..0fe699918bd6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15127,6 +15127,8 @@ self: super: with self; {
 
   radish-bdd = callPackage ../development/python-modules/radish-bdd { };
 
+  radixtarget = callPackage ../development/python-modules/radixtarget { };
+
   radon = callPackage ../development/python-modules/radon { };
 
   railroad-diagrams = callPackage ../development/python-modules/railroad-diagrams { };
