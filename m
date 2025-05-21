From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.intel-extension-for-pytorch: init at 2.7.0
Date: Wed, 21 May 2025 11:00:59 +0000
Message-ID: <409369.patch.f1aa3daddbfd@nixpkgs.nixlore.dev>
In-Reply-To: <409369@nixpkgs.nixlore.dev>
References: <409369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409369/commits/f1aa3daddbfd2565059a73a26701a251fdf099c6
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../intel-extension-for-pytorch/default.nix        | 14 ++++++++++++++
 pkgs/top-level/python-packages.nix                 |  4 ++++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/development/python-modules/intel-extension-for-pytorch/default.nix

diff --git a/pkgs/development/python-modules/intel-extension-for-pytorch/default.nix b/pkgs/development/python-modules/intel-extension-for-pytorch/default.nix
new file mode 100644
index 000000000000..bead5b8343f8
--- /dev/null
+++ b/pkgs/development/python-modules/intel-extension-for-pytorch/default.nix
@@ -0,0 +1,14 @@
+{
+  buildPythonPackage,
+  fetchPypi,
+}:
+buildPythonPackage rec {
+  pname = "intel-extension-for-pytorch";
+  version = "2.7.0";
+  format = "wheel";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c81f03a31d53..e162311a26cb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6865,6 +6865,10 @@ self: super: with self; {
 
   intelhex = callPackage ../development/python-modules/intelhex { };
 
+  intel-extension-for-pytorch =
+    callPackage ../development/python-modules/intel-extension-for-pytorch
+      { };
+
   intellifire4py = callPackage ../development/python-modules/intellifire4py { };
 
   intensity-normalization = callPackage ../development/python-modules/intensity-normalization { };
