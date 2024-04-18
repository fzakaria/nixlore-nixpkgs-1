From: "Vinny Meller" <vinnymeller@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python3Packages.steamworks: init at 0-unstable-2023-11-25
Date: Thu, 18 Apr 2024 01:32:20 +0000
Message-ID: <304943.patch.bb002ec813b8@nixpkgs.nixlore.dev>
In-Reply-To: <304943@nixpkgs.nixlore.dev>
References: <304943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304943/commits/bb002ec813b87a31ee36c7cdc79acc4c7e49d41a
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/steamworks/default.nix     | 43 +++++++++++++++++++
 .../steamworks/fix-setup-version-finder.patch |  9 ++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/steamworks/default.nix
 create mode 100644 pkgs/development/python-modules/steamworks/fix-setup-version-finder.patch

diff --git a/pkgs/development/python-modules/steamworks/default.nix b/pkgs/development/python-modules/steamworks/default.nix
new file mode 100644
index 000000000000..e1a1842fa66e
--- /dev/null
+++ b/pkgs/development/python-modules/steamworks/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  psutil,
+}:
+buildPythonPackage rec {
+  pname = "steamworks";
+  version = "0-unstable-2023-11-25";
+
+  src = fetchFromGitHub {
+    owner = "twstagg";
+    repo = "SteamworksPy";
+    rev = "2b14087a0aac1cc589ae7c804567414a6cfdcf1c";
+    hash = "sha256-sL7AhpEiDGwIbpQcrnVGU2gLoICqJDYvd5V+FEdZ6So=";
+  };
+
+  patches = [
+    ./fix-setup-version-finder.patch
+  ];
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
+    psutil
+  ];
+
+  # requires steam to be running for tests
+  doCheck = false;
+
+  pythonImportsCheck = ["steamworks"];
+
+  meta = with lib; {
+    description = "A working Python API system for Valve's Steamworks";
+    homepage = "https://github.com/twstagg/SteamworksPy";
+    changelog = "https://github.com/twstagg/SteamworksPy/blob/${src.rev}/CHANGES.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [vinnymeller];
+  };
+}
diff --git a/pkgs/development/python-modules/steamworks/fix-setup-version-finder.patch b/pkgs/development/python-modules/steamworks/fix-setup-version-finder.patch
new file mode 100644
index 000000000000..1e5bbcd13612
--- /dev/null
+++ b/pkgs/development/python-modules/steamworks/fix-setup-version-finder.patch
@@ -0,0 +1,9 @@
+--- a/setup.py
++++ b/setup.py
+@@ -10,7 +10,7 @@ working_directory = path.abspath(path.dirname(__file__))
+ with open(path.join(working_directory, 'steamworks/__init__.py'), encoding = 'utf-8') as f:
+     for line in f.readlines():
+         if '__version__' in line:
+-            version = line.split("'")[1]
++            version = line.split('"')[1]
+             break
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ef1464b3ccba..985406c55bab 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14480,6 +14480,8 @@ self: super: with self; {
 
   steamship = callPackage ../development/python-modules/steamship { };
 
+  steamworks = callPackage ../development/python-modules/steamworks { };
+
   stem = callPackage ../development/python-modules/stem { };
 
   stemming = callPackage ../development/python-modules/stemming { };
