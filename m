From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lammps-mpi: move to pkgs/by-name
Date: Tue, 17 Sep 2024 19:32:31 +0000
Message-ID: <342621.patch.c50e93897fb0@nixpkgs.nixlore.dev>
In-Reply-To: <342621@nixpkgs.nixlore.dev>
References: <342621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342621/commits/c50e93897fb04c1980249ddbcbd7f9654663f711
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lammps-mpi/package.nix | 13 +++++++++++++
 pkgs/top-level/all-packages.nix        |  6 ------
 2 files changed, 13 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/la/lammps-mpi/package.nix

diff --git a/pkgs/by-name/la/lammps-mpi/package.nix b/pkgs/by-name/la/lammps-mpi/package.nix
new file mode 100644
index 000000000000..1ac2e6a8bcb2
--- /dev/null
+++ b/pkgs/by-name/la/lammps-mpi/package.nix
@@ -0,0 +1,13 @@
+{
+  lammps,
+  mpi,
+  lowPrio,
+}:
+
+lowPrio (
+  lammps.override {
+    extraBuildInputs = [
+      mpi
+    ];
+  }
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ea232b362614..1638670bdea0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36556,12 +36556,6 @@ with pkgs;
 
   dl-poly-classic-mpi = callPackage ../applications/science/molecular-dynamics/dl-poly-classic { };
 
-  lammps-mpi = lowPrio (lammps.override {
-    extraBuildInputs = [
-      mpi
-    ];
-  });
-
   gromacs = callPackage ../applications/science/molecular-dynamics/gromacs {
     singlePrec = true;
     fftw = fftwSinglePrec;
