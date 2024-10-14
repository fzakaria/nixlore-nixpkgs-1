From: "Lutz Berger" <lutz.berger@airbus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] umdoc: 0.3.0-1 -> 0.3.3-2
Date: Mon, 14 Oct 2024 05:39:02 +0000
Message-ID: <348445.patch.2b595a3c3e5b@nixpkgs.nixlore.dev>
In-Reply-To: <348445@nixpkgs.nixlore.dev>
References: <348445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348445/commits/2b595a3c3e5b5d521854a00379fd3b26e0cbad46
X-GitHub-Login: lutzberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

move to pkgs/by-name
remove call from all-packages.nix
---
 pkgs/by-name/um/umdoc/package.nix        | 27 ++++++++++++++++++++++++
 pkgs/tools/typesetting/umdoc/default.nix | 27 ------------------------
 pkgs/top-level/all-packages.nix          |  2 --
 3 files changed, 27 insertions(+), 29 deletions(-)
 create mode 100644 pkgs/by-name/um/umdoc/package.nix
 delete mode 100644 pkgs/tools/typesetting/umdoc/default.nix

diff --git a/pkgs/by-name/um/umdoc/package.nix b/pkgs/by-name/um/umdoc/package.nix
new file mode 100644
index 000000000000..c760f13db291
--- /dev/null
+++ b/pkgs/by-name/um/umdoc/package.nix
@@ -0,0 +1,27 @@
+{ 
+  stdenv,
+  cmake,
+  texliveFull
+  }:
+
+stdenv.mkDerivation {
+  name = "umdoc";
+  version = "0.3.0-2";
+  src = fetchGit {
+	url = "https://github.com/craflin/umdoc.git";
+   	ref = "master";
+        submodules = true;
+  };
+
+  postPatch = ''
+     sed -i -e 's$include(CDeploy)$$' CMakeLists.txt
+     head -n 42 CMakeLists.txt > tmp.txt
+     mv tmp.txt CMakeLists.txt
+     export HOME=$(pwd)
+  '';
+  buildPhase =''
+  '';
+
+  buildInputs = [ cmake texliveFull ];
+
+}
diff --git a/pkgs/tools/typesetting/umdoc/default.nix b/pkgs/tools/typesetting/umdoc/default.nix
deleted file mode 100644
index 72526dff6d85..000000000000
--- a/pkgs/tools/typesetting/umdoc/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{ 
-  stdenv,
-  cmake,
-  texliveFull
-  }:
-
-stdenv.mkDerivation {
-  name = "umdoc";
-  version = "0.3.0-1";
-  src = fetchGit {
-	url = "https://github.com/craflin/umdoc.git";
-   	ref = "master";
-        submodules = true;
-  };
-
-  postPatch = ''
-     sed -i -e 's$include(CDeploy)$$' CMakeLists.txt
-     head -n 42 CMakeLists.txt > tmp.txt
-     mv tmp.txt CMakeLists.txt
-     export HOME=$(pwd)
-  '';
-  buildPhase =''
-  '';
-
-  buildInputs = [ cmake texliveFull ];
-
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 19fc68995ac7..cfe1b3d7c7e1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -40497,6 +40497,4 @@ with pkgs;
   dillo = callPackage ../by-name/di/dillo/package.nix {
     fltk = fltk13;
   };
- 
-  umdoc = callPackage ../tools/typesetting/umdoc {};
 }
