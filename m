From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ceph-csi: migrate to pkgs/by-name
Date: Mon, 12 Aug 2024 20:09:28 +0000
Message-ID: <334221.patch.0599045c7c0e@nixpkgs.nixlore.dev>
In-Reply-To: <334221@nixpkgs.nixlore.dev>
References: <334221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334221/commits/0599045c7c0eee3a8fe047d1c9cb03e419e8c5e5
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/ceph-csi/package.nix        | 34 +++++++++++++++++++++
 pkgs/tools/filesystems/ceph-csi/default.nix | 34 ---------------------
 pkgs/top-level/all-packages.nix             |  2 --
 3 files changed, 34 insertions(+), 36 deletions(-)
 create mode 100644 pkgs/by-name/ce/ceph-csi/package.nix
 delete mode 100644 pkgs/tools/filesystems/ceph-csi/default.nix

diff --git a/pkgs/by-name/ce/ceph-csi/package.nix b/pkgs/by-name/ce/ceph-csi/package.nix
new file mode 100644
index 000000000000..5d0a4c5a53a9
--- /dev/null
+++ b/pkgs/by-name/ce/ceph-csi/package.nix
@@ -0,0 +1,34 @@
+{ stdenv, lib, go, ceph, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+  pname = "ceph-csi";
+  version = "3.11.0";
+
+  nativeBuildInputs = [ go ];
+  buildInputs = [ ceph ];
+
+  src = fetchFromGitHub {
+    owner = "ceph";
+    repo = "ceph-csi";
+    rev = "v${version}";
+    sha256 = "sha256-EgHl74kJ6lTS3pqz/Hxh/2tpc1xiDNcJxzERwKops+A=";
+  };
+
+  preConfigure = ''
+    export GOCACHE=$(pwd)/.cache
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp ./_output/* $out/bin
+  '';
+
+  meta = with lib; {
+    homepage = "https://ceph.com/";
+    description = "Container Storage Interface (CSI) driver for Ceph RBD and CephFS";
+    mainProgram = "cephcsi";
+    license = [ licenses.asl20 ];
+    maintainers = with maintainers; [ johanot ];
+    platforms = [ "x86_64-linux" "aarch64-linux" ];
+  };
+}
diff --git a/pkgs/tools/filesystems/ceph-csi/default.nix b/pkgs/tools/filesystems/ceph-csi/default.nix
deleted file mode 100644
index 5d0a4c5a53a9..000000000000
--- a/pkgs/tools/filesystems/ceph-csi/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{ stdenv, lib, go, ceph, fetchFromGitHub }:
-
-stdenv.mkDerivation rec {
-  pname = "ceph-csi";
-  version = "3.11.0";
-
-  nativeBuildInputs = [ go ];
-  buildInputs = [ ceph ];
-
-  src = fetchFromGitHub {
-    owner = "ceph";
-    repo = "ceph-csi";
-    rev = "v${version}";
-    sha256 = "sha256-EgHl74kJ6lTS3pqz/Hxh/2tpc1xiDNcJxzERwKops+A=";
-  };
-
-  preConfigure = ''
-    export GOCACHE=$(pwd)/.cache
-  '';
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp ./_output/* $out/bin
-  '';
-
-  meta = with lib; {
-    homepage = "https://ceph.com/";
-    description = "Container Storage Interface (CSI) driver for Ceph RBD and CephFS";
-    mainProgram = "cephcsi";
-    license = [ licenses.asl20 ];
-    maintainers = with maintainers; [ johanot ];
-    platforms = [ "x86_64-linux" "aarch64-linux" ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2a8e717d4047..d61afe8625c8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6451,8 +6451,6 @@ with pkgs;
 
   nrg2iso = callPackage ../tools/cd-dvd/nrg2iso { };
 
-  ceph-csi = callPackage ../tools/filesystems/ceph-csi { };
-
   libceph = ceph.lib;
   inherit (callPackages ../tools/filesystems/ceph {
     lua = lua5_4; # Ceph currently requires >= 5.3
