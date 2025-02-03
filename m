From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.lightify: init at 1.0.7.3
Date: Mon, 03 Feb 2025 02:41:30 +0000
Message-ID: <379007.patch.454428d94254@nixpkgs.nixlore.dev>
In-Reply-To: <379007@nixpkgs.nixlore.dev>
References: <379007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379007/commits/454428d94254ba1cc2a9124e4d862c04090ca65f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lightify/default.nix       | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/lightify/default.nix

diff --git a/pkgs/development/python-modules/lightify/default.nix b/pkgs/development/python-modules/lightify/default.nix
new file mode 100644
index 000000000000..13bd632a991e
--- /dev/null
+++ b/pkgs/development/python-modules/lightify/default.nix
@@ -0,0 +1,34 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "lightify";
+  version = "1.0.7.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "tfriedel";
+    repo = "python-lightify";
+    tag = "v${version}";
+    hash = "sha256-zgDB1Tq4RYIeABZCjCcoB8NGt+ZhQFnFu655OghgpH0=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "lightify" ];
+
+  # tests access the network
+  doCheck = false;
+
+  meta = {
+    changelog = "https://github.com/tfriedel/python-lightify/releases/tag/${src.tag}";
+    description = "Library to work with OSRAM Lightify";
+    homepage = "https://github.com/tfriedel/python-lightify";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d366c45cd051..898d03c7456c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7495,6 +7495,8 @@ self: super: with self; {
 
   lightgbm = callPackage ../development/python-modules/lightgbm { };
 
+  lightify = callPackage ../development/python-modules/lightify { };
+
   lightning-utilities  = callPackage ../development/python-modules/lightning-utilities { };
 
   lightparam = callPackage ../development/python-modules/lightparam { };
