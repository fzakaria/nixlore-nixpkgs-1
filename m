From: "Madoura" <madouura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] ucx: add rocm support
Date: Sun, 15 Oct 2023 05:31:43 +0000
Message-ID: <261155.patch.bbd6e34c4b89@nixpkgs.nixlore.dev>
In-Reply-To: <261155@nixpkgs.nixlore.dev>
References: <261155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261155/commits/bbd6e34c4b89e6916fdb891785e6428df4282d1b
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ucx/default.nix |  4 ++--
 pkgs/top-level/all-packages.nix            | 18 ++++++++++++++----
 2 files changed, 16 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/ucx/default.nix b/pkgs/development/libraries/ucx/default.nix
index 4c2855185b0c..77c7f6d794b6 100644
--- a/pkgs/development/libraries/ucx/default.nix
+++ b/pkgs/development/libraries/ucx/default.nix
@@ -14,7 +14,7 @@ let
     paths = [ cudatoolkit cudatoolkit.lib ];
   };
 
-  rocmList = with rocmPackages; [ rocm-core rocm-runtime rocm-device-libs clr ];
+  rocmList = with rocmPackages; [ rocm-core rocm-thunk rocm-runtime rocm-device-libs clr ];
 
   rocm = symlinkJoin {
     name = "rocm";
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
     "--with-dm"
     "--with-verbs=${lib.getDev rdma-core}"
   ] ++ lib.optional enableCuda "--with-cuda=${cudatoolkit'}"
-  ++ lib.optional enableRocm "--with-rocm=${rocm}";
+  ++ lib.optionals enableRocm [ "--with-rocm=${rocm}" "--without-knem" ];
 
   postInstall = ''
     find $out/lib/ -name "*.la" -exec rm -f \{} \;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1aa590ba1f56..36a06d6c2389 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12446,10 +12446,6 @@ with pkgs;
 
   openmpi = callPackage ../development/libraries/openmpi { };
 
-  ouch = callPackage ../tools/compression/ouch { };
-
-  outils = callPackage ../tools/misc/outils { };
-
   mpi = openmpi; # this attribute should used to build MPI applications
   mpiCheckPhaseHook = callPackage ../build-support/setup-hooks/mpi-check-hook { };
 
@@ -12457,6 +12453,20 @@ with pkgs;
 
   ucx = callPackage ../development/libraries/ucx { };
 
+  ucx-cuda = ucx.override {
+    enableCuda = true;
+    enableRocm = false;
+  };
+
+  ucx-rocm = ucx.override {
+    enableCuda = false;
+    enableRocm = true;
+  };
+
+  ouch = callPackage ../tools/compression/ouch { };
+
+  outils = callPackage ../tools/misc/outils { };
+
   openmodelica = recurseIntoAttrs (callPackage ../applications/science/misc/openmodelica {});
 
   prowlarr = callPackage ../servers/prowlarr { };
