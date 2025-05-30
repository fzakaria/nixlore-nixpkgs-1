From: "Allison Bentley" <allison@bentley.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/19] python3Packages.matplotlib-scalebar: init at 0.9.0
Date: Fri, 30 May 2025 21:30:12 +0000
Message-ID: <412482.patch.64b2aebbd7e9@nixpkgs.nixlore.dev>
In-Reply-To: <412482@nixpkgs.nixlore.dev>
References: <412482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412482/commits/64b2aebbd7e96366e5a338ddcfeabac9ddff0437
X-GitHub-Login: hcenge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../matplotlib-scalebar/default.nix           | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/matplotlib-scalebar/default.nix

diff --git a/pkgs/development/python-modules/matplotlib-scalebar/default.nix b/pkgs/development/python-modules/matplotlib-scalebar/default.nix
new file mode 100644
index 000000000000..8ffa476429f3
--- /dev/null
+++ b/pkgs/development/python-modules/matplotlib-scalebar/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+
+  hatchling,
+  hatch-vcs,
+
+  matplotlib,
+}:
+
+buildPythonPackage rec {
+  pname = "matplotlib-scalebar";
+  version = "0.9.0";
+
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ppinard";
+    repo = pname;
+    tag = version;
+    hash = "sha256-qVm3nfLzlrWnrKUP2fHCsUNkNDKABFDXwL5xcQ/FBDo=";
+  };
+
+  disabled = pythonOlder "3.9";
+
+  build-system = [
+    hatchling
+    hatch-vcs
+  ];
+
+  dependencies = [
+    matplotlib
+  ];
+
+  pythonImportsCheck = [ "matplotlib_scalebar" ];
+
+  meta = with lib; {
+    description = "Provides a new artist for matplotlib to display a scale bar, aka micron bar";
+    homepage = "https://github.com/ppinard/matplotlib-scalebar";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [
+      classic-ally
+      hcenge
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7c33b3050bb6..046dd84c52e5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8622,6 +8622,8 @@ self: super: with self; {
 
   matplotlib-inline = callPackage ../development/python-modules/matplotlib-inline { };
 
+  matplotlib-scalebar = callPackage ../development/python-modules/matplotlib-scalebar { };
+
   matplotlib-sixel = callPackage ../development/python-modules/matplotlib-sixel { };
 
   matplotlib-venn = callPackage ../development/python-modules/matplotlib-venn { };
