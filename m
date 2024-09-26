From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] hpcg: move to pkgs/by-name
Date: Thu, 26 Sep 2024 19:29:59 +0000
Message-ID: <344718.patch.21377a28765e@nixpkgs.nixlore.dev>
In-Reply-To: <344718@nixpkgs.nixlore.dev>
References: <344718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344718/commits/21377a28765e05791188e72810aa672a695851d4
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hp/hpcg/package.nix | 40 ++++++++++++++++++++++++++++++++
 pkgs/tools/misc/hpcg/default.nix | 40 --------------------------------
 pkgs/top-level/all-packages.nix  |  2 --
 3 files changed, 40 insertions(+), 42 deletions(-)
 create mode 100644 pkgs/by-name/hp/hpcg/package.nix
 delete mode 100644 pkgs/tools/misc/hpcg/default.nix

diff --git a/pkgs/by-name/hp/hpcg/package.nix b/pkgs/by-name/hp/hpcg/package.nix
new file mode 100644
index 000000000000..705b095b1d80
--- /dev/null
+++ b/pkgs/by-name/hp/hpcg/package.nix
@@ -0,0 +1,40 @@
+{ lib, stdenv, fetchurl, mpi } :
+
+stdenv.mkDerivation rec {
+  pname = "hpcg";
+  version = "3.1";
+
+  src = fetchurl {
+    url = "http://www.hpcg-benchmark.org/downloads/hpcg-${version}.tar.gz";
+    sha256 = "197lw2nwmzsmfsbvgvi8z7kj69n374kgfzzp8pkmk7mp2vkk991k";
+  };
+
+  buildInputs = [ mpi ];
+
+  makeFlags = [ "arch=Linux_MPI" ];
+
+  enableParallelBuilding = true;
+
+  dontConfigure = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/share/hpcg
+
+    cp bin/xhpcg $out/bin
+    cp bin/hpcg.dat $out/share/hpcg
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "HPC conjugate gradient benchmark";
+    homepage = "https://www.hpcg-benchmark.org";
+    platforms = platforms.linux;
+    license = licenses.bsd3;
+    maintainers = [ maintainers.markuskowa ];
+    mainProgram = "xhpcg";
+  };
+}
+
diff --git a/pkgs/tools/misc/hpcg/default.nix b/pkgs/tools/misc/hpcg/default.nix
deleted file mode 100644
index 705b095b1d80..000000000000
--- a/pkgs/tools/misc/hpcg/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{ lib, stdenv, fetchurl, mpi } :
-
-stdenv.mkDerivation rec {
-  pname = "hpcg";
-  version = "3.1";
-
-  src = fetchurl {
-    url = "http://www.hpcg-benchmark.org/downloads/hpcg-${version}.tar.gz";
-    sha256 = "197lw2nwmzsmfsbvgvi8z7kj69n374kgfzzp8pkmk7mp2vkk991k";
-  };
-
-  buildInputs = [ mpi ];
-
-  makeFlags = [ "arch=Linux_MPI" ];
-
-  enableParallelBuilding = true;
-
-  dontConfigure = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin $out/share/hpcg
-
-    cp bin/xhpcg $out/bin
-    cp bin/hpcg.dat $out/share/hpcg
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "HPC conjugate gradient benchmark";
-    homepage = "https://www.hpcg-benchmark.org";
-    platforms = platforms.linux;
-    license = licenses.bsd3;
-    maintainers = [ maintainers.markuskowa ];
-    mainProgram = "xhpcg";
-  };
-}
-
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 36909331c849..b37faed71576 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30180,8 +30180,6 @@ with pkgs;
 
   hpack = haskell.lib.compose.justStaticExecutables haskellPackages.hpack;
 
-  hpcg = callPackage ../tools/misc/hpcg { };
-
   hpl = callPackage ../tools/misc/hpl { };
 
   hpmyroom = libsForQt5.callPackage ../applications/networking/hpmyroom { };
