From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] vpcs: migrate to pkgs/by-name, format with nixfmt-rfc-style
Date: Tue, 17 Sep 2024 20:07:16 +0000
Message-ID: <342625.patch.ce6a11f47104@nixpkgs.nixlore.dev>
In-Reply-To: <342625@nixpkgs.nixlore.dev>
References: <342625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342625/commits/ce6a11f471044bfb94d9e4e821001a33d6ddaa2f
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/vpcs/default.nix           | 60 -------------------
 pkgs/by-name/vp/vpcs/package.nix              | 55 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 55 insertions(+), 62 deletions(-)
 delete mode 100644 pkgs/applications/virtualization/vpcs/default.nix
 create mode 100644 pkgs/by-name/vp/vpcs/package.nix

diff --git a/pkgs/applications/virtualization/vpcs/default.nix b/pkgs/applications/virtualization/vpcs/default.nix
deleted file mode 100644
index 15f769ef9698..000000000000
--- a/pkgs/applications/virtualization/vpcs/default.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, testers
-, vpcs
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "vpcs";
-  version = "0.8.3";
-
-  src = fetchFromGitHub {
-    owner = "GNS3";
-    repo = "vpcs";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-OKi4sC4fmKtkJkkpHZ6OfeIDaBafVrJXGXh1R6gLPFY=";
-  };
-
-  sourceRoot = "${finalAttrs.src.name}/src";
-
-  buildPhase = ''
-    runHook preBuild
-
-    MKOPT="CC=${stdenv.cc.targetPrefix}cc" ./mk.sh ${stdenv.buildPlatform.linuxArch}
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    install -D -m555 vpcs $out/bin/vpcs
-    install -D -m444 ../man/vpcs.1 $out/share/man/man1/vpcs.1
-
-    runHook postInstall
-  '';
-
-  enableParallelBuilding = true;
-
-  passthru = {
-    tests.version = testers.testVersion {
-      package = vpcs;
-      command = "vpcs -v";
-    };
-  };
-
-  meta = with lib; {
-    description = "Simple virtual PC simulator";
-    longDescription = ''
-      The VPCS (Virtual PC Simulator) can simulate up to 9 PCs. You can
-      ping/traceroute them, or ping/traceroute the other hosts/routers from the
-      VPCS when you study the Cisco routers in the dynamips.
-    '';
-    inherit (finalAttrs.src.meta) homepage;
-    license = licenses.bsd2;
-    platforms = platforms.linux ++ platforms.darwin;
-    mainProgram = "vpcs";
-    maintainers = with maintainers; [ anthonyroussel ];
-  };
-})
diff --git a/pkgs/by-name/vp/vpcs/package.nix b/pkgs/by-name/vp/vpcs/package.nix
new file mode 100644
index 000000000000..0b8582c54a47
--- /dev/null
+++ b/pkgs/by-name/vp/vpcs/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  testers,
+  vpcs,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "vpcs";
+  version = "0.8.3";
+
+  src = fetchFromGitHub {
+    owner = "GNS3";
+    repo = "vpcs";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-OKi4sC4fmKtkJkkpHZ6OfeIDaBafVrJXGXh1R6gLPFY=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/src";
+
+  buildPhase = ''
+    runHook preBuild
+
+    MKOPT="CC=${stdenv.cc.targetPrefix}cc" ./mk.sh ${stdenv.buildPlatform.linuxArch}
+
+    runHook postBuild
+  '';
+
+  postInstall = ''
+    install -D -m555 vpcs $out/bin/vpcs
+    install -D -m444 ../man/vpcs.1 $out/share/man/man1/vpcs.1
+  '';
+
+  enableParallelBuilding = true;
+
+  passthru.tests.version = testers.testVersion {
+    package = vpcs;
+    command = "vpcs -v";
+  };
+
+  meta = with lib; {
+    description = "Simple virtual PC simulator";
+    longDescription = ''
+      The VPCS (Virtual PC Simulator) can simulate up to 9 PCs. You can
+      ping/traceroute them, or ping/traceroute the other hosts/routers from the
+      VPCS when you study the Cisco routers in the dynamips.
+    '';
+    inherit (finalAttrs.src.meta) homepage;
+    license = licenses.bsd2;
+    platforms = platforms.linux ++ platforms.darwin;
+    mainProgram = "vpcs";
+    maintainers = with maintainers; [ anthonyroussel ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9b57916434ed..0515125e06fc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33731,8 +33731,6 @@ with pkgs;
 
   vivictpp = callPackage ../applications/video/vivictpp { };
 
-  vpcs = callPackage ../applications/virtualization/vpcs { };
-
   primusLib = callPackage ../tools/X11/primus/lib.nix {
     nvidia_x11 = linuxPackages.nvidia_x11.override { libsOnly = true; };
   };
