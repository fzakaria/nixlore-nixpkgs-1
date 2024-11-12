From: "Federico Beffa" <beffa@fbengineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python312Packages.rectpack: init at 0.2.2
Date: Tue, 12 Nov 2024 19:52:55 +0000
Message-ID: <355499.patch.6ba3db77f27c@nixpkgs.nixlore.dev>
In-Reply-To: <355499@nixpkgs.nixlore.dev>
References: <355499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355499/commits/6ba3db77f27cbc555d58b6e860c5c5f6c1a9ef93
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rectpack/default.nix       | 30 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/rectpack/default.nix

diff --git a/pkgs/development/python-modules/rectpack/default.nix b/pkgs/development/python-modules/rectpack/default.nix
new file mode 100644
index 000000000000..c822fd633ef1
--- /dev/null
+++ b/pkgs/development/python-modules/rectpack/default.nix
@@ -0,0 +1,30 @@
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
+
+  src = fetchFromGitHub {
+    owner = "secnot";
+    repo = "rectpack";
+    rev = version;
+    hash = "sha256-kU0TT3wiudcLXrT+lYPYHYRtf7aNj/IKpnYKb/H91ng=";
+  };
+
+  nativeBuildInputs = [ setuptools ];
+
+  # tests are base on nose
+  pythonImportsCheck = [ "rectpack" ];
+
+  meta = with lib; {
+    description = "A collection of algorithms for solving the 2D knapsack problem";
+    homepage = "https://github.com/secnot/rectpack";
+    license = licenses.asl20;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9999d745e3ac..c8dc5f249a44 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13631,6 +13631,8 @@ self: super: with self; {
 
   recordlinkage = callPackage ../development/python-modules/recordlinkage { };
 
+  rectpack = callPackage ../development/python-modules/rectpack { };
+
   recurring-ical-events = callPackage ../development/python-modules/recurring-ical-events { };
 
   recursive-pth-loader = toPythonModule (callPackage ../development/python-modules/recursive-pth-loader { });
