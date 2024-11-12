From: "Federico Beffa" <beffa@fbengineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python312Packages.rectpack: init at 0.2.2
Date: Tue, 12 Nov 2024 20:25:14 +0000
Message-ID: <355506.patch.8cd90aba7cf9@nixpkgs.nixlore.dev>
In-Reply-To: <355506@nixpkgs.nixlore.dev>
References: <355506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355506/commits/8cd90aba7cf9cf3a79ec410a7c0cbee45cddd1b7
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rectpack/default.nix       | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/rectpack/default.nix

diff --git a/pkgs/development/python-modules/rectpack/default.nix b/pkgs/development/python-modules/rectpack/default.nix
new file mode 100644
index 000000000000..d469d7021ef3
--- /dev/null
+++ b/pkgs/development/python-modules/rectpack/default.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "rectpack";
+  version = "0.2.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "secnot";
+    repo = "rectpack";
+    rev = version;
+    hash = "sha256-kU0TT3wiudcLXrT+lYPYHYRtf7aNj/IKpnYKb/H91ng=";
+  };
+
+  build-system = [ setuptools ];
+
+  # tests are base on nose
+  doCheck = false;
+
+  pythonImportsCheck = [ "rectpack" ];
+
+  meta = with lib; {
+    description = "Collection of algorithms for solving the 2D knapsack problem";
+    homepage = "https://github.com/secnot/rectpack";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ fbeffa ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a6a004a1d6b3..22129349db53 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13912,6 +13912,8 @@ self: super: with self; {
 
   recordlinkage = callPackage ../development/python-modules/recordlinkage { };
 
+  rectpack = callPackage ../development/python-modules/rectpack { };
+
   recurring-ical-events = callPackage ../development/python-modules/recurring-ical-events { };
 
   recursive-pth-loader = toPythonModule (callPackage ../development/python-modules/recursive-pth-loader { });
