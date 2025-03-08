From: "TheColorman" <github@colorman.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] problemtools: init at v1.20231016
Date: Sat, 08 Mar 2025 16:38:22 +0000
Message-ID: <388243.patch.bd5ed20be8b8@nixpkgs.nixlore.dev>
In-Reply-To: <388243@nixpkgs.nixlore.dev>
References: <388243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388243/commits/bd5ed20be8b8798605e0faf704cbc4f3d4b1c9fd
X-GitHub-Login: TheColorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/problemtools/package.nix      | 48 +++++++++++++++++++
 pkgs/by-name/pr/problemtools/remove-git.patch | 24 ++++++++++
 2 files changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/pr/problemtools/package.nix
 create mode 100644 pkgs/by-name/pr/problemtools/remove-git.patch

diff --git a/pkgs/by-name/pr/problemtools/package.nix b/pkgs/by-name/pr/problemtools/package.nix
new file mode 100644
index 000000000000..db8891fb2cfc
--- /dev/null
+++ b/pkgs/by-name/pr/problemtools/package.nix
@@ -0,0 +1,48 @@
+{
+  fetchFromGitHub,
+  python3Packages,
+  automake,
+  autoconf,
+  boost,
+  gmp,
+  lib,
+}: let
+  version = "1.20231016";
+in
+  python3Packages.buildPythonApplication {
+    inherit version;
+    pname = "problemtools";
+    pyproject = true;
+
+    src = fetchFromGitHub {
+      owner = "kattis";
+      repo = "problemtools";
+      rev = version;
+      hash = "sha256-3Tk+GMIAbnUMg/PvEYvU8ADbQunmGrD8mWDxmMjS5cY=";
+      fetchSubmodules = true;
+    };
+
+    patches = [./remove-git.patch];
+
+    nativeBuildInputs = [
+      python3Packages.setuptools
+      automake
+      autoconf
+    ];
+
+    propagatedBuildInputs = [
+      gmp
+      boost
+      python3Packages.pyyaml
+      python3Packages.plasTeX
+    ];
+
+    meta = {
+      description = "Tools to manage problem packages using the Kattis problem package format";
+      license = lib.licenses.mit;
+      mainProgram = "verifyproblem";
+      maintainers = with lib.maintainers; [TheColorman];
+      homepage = "https://github.com/Kattis/problemtools";
+      platforms = lib.platforms.linux;
+    };
+  }
diff --git a/pkgs/by-name/pr/problemtools/remove-git.patch b/pkgs/by-name/pr/problemtools/remove-git.patch
new file mode 100644
index 000000000000..32414f029ccc
--- /dev/null
+++ b/pkgs/by-name/pr/problemtools/remove-git.patch
@@ -0,0 +1,24 @@
+diff --git a/Makefile b/Makefile
+index 296634e..07b8904 100644
+--- a/Makefile
++++ b/Makefile
+@@ -7,4 +7,4 @@ builddeb: checktestdata
+ checktestdata: support/checktestdata/bootstrap
+ 
+ support/checktestdata/bootstrap:
+-	git submodule update --init
++	# git submodule update --init
+diff --git a/support/Makefile b/support/Makefile
+index d90a363..874540e 100644
+--- a/support/Makefile
++++ b/support/Makefile
+@@ -16,7 +16,7 @@ $(CONF): checktestdata/bootstrap
+ 	cd checktestdata && ./bootstrap
+ 
+ checktestdata/bootstrap:
+-	git submodule update --init
++	# git submodule update --init
+ 
+ clean:
+ 	$(foreach prog,$(PROGRAMS),$(MAKE) -C $(prog) clean;)
+
