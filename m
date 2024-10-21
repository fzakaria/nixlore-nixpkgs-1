From: "Federico Beffa" <beffa@fbengineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xschem: move to name based directory
Date: Mon, 21 Oct 2024 12:03:43 +0000
Message-ID: <350226.patch.cfd8f6613bf9@nixpkgs.nixlore.dev>
In-Reply-To: <350226@nixpkgs.nixlore.dev>
References: <350226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350226/commits/cfd8f6613bf9c8cc5a8d833ac3f02afc0f6fc48e
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/electronics/xschem/default.nix    | 47 -------------------
 pkgs/by-name/xs/xschem/package.nix            | 47 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 47 insertions(+), 49 deletions(-)
 delete mode 100644 pkgs/applications/science/electronics/xschem/default.nix
 create mode 100644 pkgs/by-name/xs/xschem/package.nix

diff --git a/pkgs/applications/science/electronics/xschem/default.nix b/pkgs/applications/science/electronics/xschem/default.nix
deleted file mode 100644
index c5146b61011a..000000000000
--- a/pkgs/applications/science/electronics/xschem/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{ stdenv
-, fetchFromGitHub
-, lib
-, bison
-, cairo
-, flex
-, libX11
-, libXpm
-, pkg-config
-, tcl
-, tk
-}:
-
-stdenv.mkDerivation rec {
-  pname = "xschem";
-  version = "3.4.5";
-
-  src = fetchFromGitHub {
-    owner = "StefanSchippers";
-    repo = "xschem";
-    rev = version;
-    hash = "sha256-+ygwHkQOXmkoNgcuofwuaZcpYTAV6sOmvO4xeE+8DXE=";
-  };
-
-  nativeBuildInputs = [ bison flex pkg-config ];
-
-  buildInputs = [ cairo libX11 libXpm tcl tk ];
-
-  hardeningDisable = [ "format" ];
-
-  meta = with lib; {
-    broken = stdenv.hostPlatform.isDarwin;
-    description = "Schematic capture and netlisting EDA tool";
-    longDescription = ''
-      Xschem is a schematic capture program, it allows creation of
-      hierarchical representation of circuits with a top down approach.
-      By focusing on interfaces, hierarchy and instance properties a
-      complex system can be described in terms of simpler building
-      blocks. A VHDL or Verilog or Spice netlist can be generated from
-      the drawn schematic, allowing the simulation of the circuit.
-    '';
-    homepage = "https://xschem.sourceforge.io/stefan/";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ fbeffa ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/by-name/xs/xschem/package.nix b/pkgs/by-name/xs/xschem/package.nix
new file mode 100644
index 000000000000..c5146b61011a
--- /dev/null
+++ b/pkgs/by-name/xs/xschem/package.nix
@@ -0,0 +1,47 @@
+{ stdenv
+, fetchFromGitHub
+, lib
+, bison
+, cairo
+, flex
+, libX11
+, libXpm
+, pkg-config
+, tcl
+, tk
+}:
+
+stdenv.mkDerivation rec {
+  pname = "xschem";
+  version = "3.4.5";
+
+  src = fetchFromGitHub {
+    owner = "StefanSchippers";
+    repo = "xschem";
+    rev = version;
+    hash = "sha256-+ygwHkQOXmkoNgcuofwuaZcpYTAV6sOmvO4xeE+8DXE=";
+  };
+
+  nativeBuildInputs = [ bison flex pkg-config ];
+
+  buildInputs = [ cairo libX11 libXpm tcl tk ];
+
+  hardeningDisable = [ "format" ];
+
+  meta = with lib; {
+    broken = stdenv.hostPlatform.isDarwin;
+    description = "Schematic capture and netlisting EDA tool";
+    longDescription = ''
+      Xschem is a schematic capture program, it allows creation of
+      hierarchical representation of circuits with a top down approach.
+      By focusing on interfaces, hierarchy and instance properties a
+      complex system can be described in terms of simpler building
+      blocks. A VHDL or Verilog or Spice netlist can be generated from
+      the drawn schematic, allowing the simulation of the circuit.
+    '';
+    homepage = "https://xschem.sourceforge.io/stefan/";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ fbeffa ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f3a9536c70ec..075f070d8c3b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36564,8 +36564,6 @@ with pkgs;
 
   xoscope = callPackage ../applications/science/electronics/xoscope { };
 
-  xschem = callPackage ../applications/science/electronics/xschem { };
-
   xyce = callPackage ../applications/science/electronics/xyce { };
 
   xyce-parallel = callPackage ../applications/science/electronics/xyce {
