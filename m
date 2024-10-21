From: "Elliot Cameron" <nixpkgs-commits@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.remctl: init at 3.18
Date: Mon, 21 Oct 2024 10:31:22 +0000
Message-ID: <350206.patch.100bad6ad374@nixpkgs.nixlore.dev>
In-Reply-To: <350206@nixpkgs.nixlore.dev>
References: <350206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350206/commits/100bad6ad37495d85c69b2b1e8cba48a8a16d16e
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/remctl/default.nix         | 21 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/python-modules/remctl/default.nix

diff --git a/pkgs/development/python-modules/remctl/default.nix b/pkgs/development/python-modules/remctl/default.nix
new file mode 100644
index 000000000000..3e672e9e56d2
--- /dev/null
+++ b/pkgs/development/python-modules/remctl/default.nix
@@ -0,0 +1,21 @@
+{
+  lib,
+  buildPythonPackage,
+  pythonOlder,
+  remctl-c, # remctl from pkgs, not from pythonPackages
+  typing,
+}:
+
+buildPythonPackage {
+  inherit (remctl-c)
+    meta
+    pname
+    src
+    version
+    ;
+  setSourceRoot = "sourceRoot=$(echo */python)";
+
+  buildInputs = [ remctl-c ];
+
+  propagatedBuildInputs = lib.optionals (pythonOlder "3.5") [ typing ];
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e947b31d60cd..7df6e6e7a9eb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13552,6 +13552,10 @@ self: super: with self; {
 
   remarshal = callPackage ../development/python-modules/remarshal { };
 
+  remctl = callPackage ../development/python-modules/remctl {
+    remctl-c = pkgs.remctl;
+  };
+
   remi = callPackage ../development/python-modules/remi { };
 
   remote-pdb = callPackage ../development/python-modules/remote-pdb { };
