From: "Spencer Pogorzelski" <34356756+spencerpogo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] python3Packages.jfx-bridge: init at 1.0.0
Date: Mon, 30 Dec 2024 05:26:45 +0000
Message-ID: <369305.patch.3aafc1f84f47@nixpkgs.nixlore.dev>
In-Reply-To: <369305@nixpkgs.nixlore.dev>
References: <369305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369305/commits/3aafc1f84f474323fa93c6164b565c801e52a799
X-GitHub-Login: spencerpogo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jfx-bridge/default.nix     | 50 +++++++++++++++++++
 .../jfx-bridge/no-invoke-git.patch            | 13 +++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 65 insertions(+)
 create mode 100644 pkgs/development/python-modules/jfx-bridge/default.nix
 create mode 100644 pkgs/development/python-modules/jfx-bridge/no-invoke-git.patch

diff --git a/pkgs/development/python-modules/jfx-bridge/default.nix b/pkgs/development/python-modules/jfx-bridge/default.nix
new file mode 100644
index 000000000000..b2a5253bd149
--- /dev/null
+++ b/pkgs/development/python-modules/jfx-bridge/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  setuptools,
+  wheel,
+}:
+
+buildPythonPackage rec {
+  pname = "jfx-bridge";
+  version = "1.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "justfoxing";
+    repo = "jfx_bridge";
+    tag = version;
+    hash = "sha256-fpUrKNGqTpthhTfohCbwO1GBDAP/YnLWeapVhZftldg=";
+  };
+
+  patches = [ ./no-invoke-git.patch ];
+  postPatch = ''
+    substituteInPlace ./setup.py --subst-var-by version ${version}
+  '';
+
+  build-system = [ setuptools ];
+
+  doCheck = true;
+  nativeCheckInputs = [ pytestCheckHook ];
+  preCheck = ''
+    python test_bridge_server.py &
+  '';
+
+  disabledTests = [
+    # known to cause timeout with newer python (acknowledged in test comment)
+    "test_nonreturn_marker_local"
+    # the mechanisms that hook into the python import machinery seem broken on newer python
+    "TestBridgeHookImport"
+  ];
+
+  pythonImportsCheck = [ "jfx_bridge" ];
+
+  meta = {
+    description = "Base Python2/3 RPC bridge used for ghidra_bridge";
+    homepage = "https://github.com/justfoxing/jfx_bridge";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ scoder12 ];
+  };
+}
diff --git a/pkgs/development/python-modules/jfx-bridge/no-invoke-git.patch b/pkgs/development/python-modules/jfx-bridge/no-invoke-git.patch
new file mode 100644
index 000000000000..2c1f53ca2d6c
--- /dev/null
+++ b/pkgs/development/python-modules/jfx-bridge/no-invoke-git.patch
@@ -0,0 +1,13 @@
+diff --git a/setup.py b/setup.py
+index 079cb01..c5e71b8 100644
+--- a/setup.py
++++ b/setup.py
+@@ -6,7 +6,7 @@ with open("README.md", "r") as fh:
+     long_description = fh.read()
+ 
+ # determine the version, then write it out into the bridge.py file
+-version = subprocess.check_output("git describe --tags", shell=True).decode("utf-8").strip()
++version = "@version@"
+ # check if this is a non-tag release and remark it as a dev release
+ if "-" in version:
+     ver, commits, hash = version.split("-")
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8baf58516228..023fef810a76 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6800,6 +6800,8 @@ self: super: with self; {
 
   jh2 = callPackage ../development/python-modules/jh2 { };
 
+  jfx-bridge = callPackage ../development/python-modules/jfx-bridge { };
+
   jianpu-ly = callPackage ../development/python-modules/jianpu-ly { };
 
   jieba = callPackage ../development/python-modules/jieba { };
