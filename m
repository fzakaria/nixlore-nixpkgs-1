From: "Johan Larsson" <jolars@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.scipy-stubs: init at 1.16.0.0
Date: Fri, 27 Jun 2025 09:43:44 +0000
Message-ID: <420481.patch.b0575c6fd24c@nixpkgs.nixlore.dev>
In-Reply-To: <420481@nixpkgs.nixlore.dev>
References: <420481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420481/commits/b0575c6fd24c750a46209f20a518b829f39b99e5
X-GitHub-Login: jolars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/scipy-stubs/default.nix    | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/scipy-stubs/default.nix

diff --git a/pkgs/development/python-modules/scipy-stubs/default.nix b/pkgs/development/python-modules/scipy-stubs/default.nix
new file mode 100644
index 000000000000..3a64ae17a484
--- /dev/null
+++ b/pkgs/development/python-modules/scipy-stubs/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  hatchling,
+  optype,
+  scipy,
+}:
+
+buildPythonPackage rec {
+  pname = "scipy-stubs";
+  version = "1.16.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "scipy";
+    repo = "scipy-stubs";
+    tag = "v${version}";
+    hash = "sha256-LuBypvtbLp7Zo8Rou1JwBwJjZr0BBic25dhX5Yg1Esk=";
+  };
+
+  disabled = pythonOlder "3.11";
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    optype
+  ];
+
+  optional-dependencies = {
+    scipy = [
+      scipy
+    ];
+  };
+
+  nativeCheckInputs = [
+    scipy
+  ];
+
+  meta = {
+    description = "Typing Stubs for SciPy";
+    homepage = "https://github.com/scipy/scipy-stubs";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ jolars ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ab3a2a7f7543..7968e62150af 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15913,6 +15913,8 @@ self: super: with self; {
 
   scipy = callPackage ../development/python-modules/scipy { };
 
+  scipy-stubs = callPackage ../development/python-modules/scipy-stubs { };
+
   scmrepo = callPackage ../development/python-modules/scmrepo { };
 
   scooby = callPackage ../development/python-modules/scooby { };
