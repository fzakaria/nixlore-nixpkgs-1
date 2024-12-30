From: "Spencer Pogorzelski" <34356756+spencerpogo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] python3Packages.ghidra-bridge: init at 1.0.0
Date: Mon, 30 Dec 2024 05:26:46 +0000
Message-ID: <369305.patch.05b4079354af@nixpkgs.nixlore.dev>
In-Reply-To: <369305@nixpkgs.nixlore.dev>
References: <369305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369305/commits/05b4079354af2f7ab12297d51716809a30bbd6f6
X-GitHub-Login: spencerpogo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ghidra-bridge/default.nix  | 39 +++++++++++++++++++
 .../ghidra-bridge/no-invoke-git.patch         | 13 +++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/ghidra-bridge/default.nix
 create mode 100644 pkgs/development/python-modules/ghidra-bridge/no-invoke-git.patch

diff --git a/pkgs/development/python-modules/ghidra-bridge/default.nix b/pkgs/development/python-modules/ghidra-bridge/default.nix
new file mode 100644
index 000000000000..22683a46f6fc
--- /dev/null
+++ b/pkgs/development/python-modules/ghidra-bridge/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  jfx-bridge,
+  setuptools,
+  wheel,
+}:
+
+buildPythonPackage rec {
+  pname = "ghidra-bridge";
+  version = "1.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "justfoxing";
+    repo = "ghidra_bridge";
+    tag = version;
+    hash = "sha256-VcAl1tamsuHvZRtBP0+DCl2A9d7E6aoj2AbJhEcBNMM=";
+  };
+
+  patches = [ ./no-invoke-git.patch ];
+  postPatch = ''
+    substituteInPlace ./setup.py --subst-var-by version ${version}
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [ jfx-bridge ];
+
+  pythonImportsCheck = [ "ghidra_bridge" ];
+
+  meta = {
+    description = "Python 3 bridge to Ghidra's Python scripting";
+    homepage = "https://github.com/justfoxing/ghidra_bridge";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ scoder12 ];
+  };
+}
diff --git a/pkgs/development/python-modules/ghidra-bridge/no-invoke-git.patch b/pkgs/development/python-modules/ghidra-bridge/no-invoke-git.patch
new file mode 100644
index 000000000000..f82ebccde6ea
--- /dev/null
+++ b/pkgs/development/python-modules/ghidra-bridge/no-invoke-git.patch
@@ -0,0 +1,13 @@
+diff --git a/setup.py b/setup.py
+index 9a2abe0..75ce109 100644
+--- a/setup.py
++++ b/setup.py
+@@ -6,7 +6,7 @@ with open("README.md", "r") as fh:
+ 
+ # determine the version, then write it out into the bridge.py file
+ version = (
+-    subprocess.check_output("git describe --tags", shell=True).decode("utf-8").strip()
++    "@version@"
+ )
+ # check if this is a non-tag release and remark it as a dev release
+ if "-" in version:
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 023fef810a76..63222e374f80 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5371,6 +5371,8 @@ self: super: with self; {
 
   ghdiff = callPackage ../development/python-modules/ghdiff { };
 
+  ghidra-bridge = callPackage ../development/python-modules/ghidra-bridge { };
+
   ghome-foyer-api = callPackage ../development/python-modules/ghome-foyer-api { };
 
   ghp-import = callPackage ../development/python-modules/ghp-import { };
