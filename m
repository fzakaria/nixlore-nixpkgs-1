From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] python313Packages.pyephember2: init at 0.4.12
Date: Fri, 02 May 2025 15:56:32 +0000
Message-ID: <403659.patch.bc99911f2af7@nixpkgs.nixlore.dev>
In-Reply-To: <403659@nixpkgs.nixlore.dev>
References: <403659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403659/commits/bc99911f2af75e64319e013824ddfc8957510e32
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyephember2/default.nix    | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyephember2/default.nix

diff --git a/pkgs/development/python-modules/pyephember2/default.nix b/pkgs/development/python-modules/pyephember2/default.nix
new file mode 100644
index 000000000000..35af2f5e8da1
--- /dev/null
+++ b/pkgs/development/python-modules/pyephember2/default.nix
@@ -0,0 +1,41 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  paho-mqtt,
+  requests,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "pyephember2";
+  version = "0.4.12";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "roberty99";
+    repo = "pyephember2";
+    tag = version;
+    hash = "sha256-R63Ts+1620QQOFF8o2/6CFNZi5jAeWTQkElgqZhNA7c=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    paho-mqtt
+    requests
+  ];
+
+  pythonImportsCheck = [ "pyephember2" ];
+
+  # upstream has no tests
+  doCheck = false;
+
+  meta = {
+    changelog = "https://github.com/roberty99/pyephember2/releases/tag/${src.tag}";
+    description = "Python library to work with ember from EPH Controls";
+    homepage = "https://github.com/ttroy50/pyephember";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b6e86fbb6c43..b2105accad4c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12258,6 +12258,8 @@ self: super: with self; {
 
   pyephember = callPackage ../development/python-modules/pyephember { };
 
+  pyephember2 = callPackage ../development/python-modules/pyephember2 { };
+
   pyepsg = callPackage ../development/python-modules/pyepsg { };
 
   pyerfa = callPackage ../development/python-modules/pyerfa { };
