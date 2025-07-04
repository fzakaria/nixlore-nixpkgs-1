From: =?utf-8?q?Arcadio_Rubio_Garc=C3=ADa?= <arcadio@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kallisto: cleanup and migrate to pkgs/by-name
Date: Fri, 04 Jul 2025 21:18:12 +0000
Message-ID: <422528.patch.ed5ccae729e3@nixpkgs.nixlore.dev>
In-Reply-To: <422528@nixpkgs.nixlore.dev>
References: <422528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422528/commits/ed5ccae729e341970cf9e32fb4c392d6b7f7405c
X-GitHub-Login: arcadio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/biology/kallisto/default.nix      | 48 ---------------
 pkgs/by-name/ka/kallisto/package.nix          | 60 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 60 insertions(+), 52 deletions(-)
 delete mode 100644 pkgs/applications/science/biology/kallisto/default.nix
 create mode 100644 pkgs/by-name/ka/kallisto/package.nix

diff --git a/pkgs/applications/science/biology/kallisto/default.nix b/pkgs/applications/science/biology/kallisto/default.nix
deleted file mode 100644
index 9ba81327710d..000000000000
--- a/pkgs/applications/science/biology/kallisto/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoconf,
-  cmake,
-  hdf5,
-  zlib,
-  nix-update-script,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "kallisto";
-  version = "0.51.1";
-
-  src = fetchFromGitHub {
-    repo = "kallisto";
-    owner = "pachterlab";
-    rev = "v${version}";
-    sha256 = "sha256-hfdeztEyHvuOnLS71oSv8sPqFe2UCX5KlANqrT/Gfx8=";
-  };
-
-  nativeBuildInputs = [
-    autoconf
-    cmake
-  ];
-
-  buildInputs = [
-    hdf5
-    zlib
-  ];
-
-  cmakeFlags = [ "-DUSE_HDF5=ON" ];
-
-  # Parallel build fails in some cases: https://github.com/pachterlab/kallisto/issues/160
-  enableParallelBuilding = false;
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = with lib; {
-    description = "Program for quantifying abundances of transcripts from RNA-Seq data";
-    mainProgram = "kallisto";
-    homepage = "https://pachterlab.github.io/kallisto";
-    license = licenses.bsd2;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ arcadio ];
-  };
-}
diff --git a/pkgs/by-name/ka/kallisto/package.nix b/pkgs/by-name/ka/kallisto/package.nix
new file mode 100644
index 000000000000..1a252345512e
--- /dev/null
+++ b/pkgs/by-name/ka/kallisto/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoconf,
+  cmake,
+  hdf5,
+  versionCheckHook,
+  zlib,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "kallisto";
+  version = "0.51.1";
+
+  src = fetchFromGitHub {
+    repo = "kallisto";
+    owner = "pachterlab";
+    rev = "v${version}";
+    sha256 = "sha256-hfdeztEyHvuOnLS71oSv8sPqFe2UCX5KlANqrT/Gfx8=";
+  };
+
+  nativeBuildInputs = [
+    autoconf
+    cmake
+  ];
+
+  buildInputs = [
+    hdf5
+    zlib
+  ];
+
+  cmakeFlags = [ "-DUSE_HDF5=ON" ];
+
+  enableParallelBuilding = false;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    description = "Near-optimal quantification of transcripts from RNA-seq data";
+    longDescription = ''
+      kallisto is a program for quantifying abundances of transcripts
+      from RNA sequencing data, or more generally of target sequences
+      using high-throughput sequencing reads. It is based on the novel
+      idea of pseudoalignment for rapidly determining the
+      compatibility of reads with targets, without the need for
+      alignment.
+    '';
+    mainProgram = "kallisto";
+    homepage = "https://pachterlab.github.io/kallisto";
+    license = licenses.bsd2;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.arcadio ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 165a1309d0d7..d5df4ebfeaa8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15312,10 +15312,6 @@ with pkgs;
     inherit (llvmPackages) openmp;
   };
 
-  kallisto = callPackage ../applications/science/biology/kallisto {
-    autoconf = buildPackages.autoconf269;
-  };
-
   mirtk = callPackage ../development/libraries/science/biology/mirtk { itk = itk_5_2; };
 
   nest = callPackage ../applications/science/biology/nest { };
