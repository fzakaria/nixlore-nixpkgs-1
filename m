From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] optee-os: init at 3.21.0
Date: Fri, 06 Dec 2024 02:58:00 +0000
Message-ID: <362293.patch.6f399b3f08ef@nixpkgs.nixlore.dev>
In-Reply-To: <362293@nixpkgs.nixlore.dev>
References: <362293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362293/commits/6f399b3f08ef18f52a9cf23cfe0300bae4a9d23a
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change adds two builds of OP-TEE OS (qemu armv7 & qemu aarch64) as well
as a function that can be used for building OP-TEE OS for any board.
This follows the pattern similar to buildUBoot and
buildArmTrustedFirmware.
---
 pkgs/misc/optee-os/default.nix  | 96 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  6 +++
 2 files changed, 102 insertions(+)
 create mode 100644 pkgs/misc/optee-os/default.nix

diff --git a/pkgs/misc/optee-os/default.nix b/pkgs/misc/optee-os/default.nix
new file mode 100644
index 000000000000..13278e1ba078
--- /dev/null
+++ b/pkgs/misc/optee-os/default.nix
@@ -0,0 +1,96 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, pkgsBuildBuild
+, dtc
+}:
+
+let
+  defaultVersion = "3.21.0";
+  defaultSrc = fetchFromGitHub {
+    owner = "OP-TEE";
+    repo = "optee_os";
+    rev = defaultVersion;
+    hash = "sha256-0Xqjlb5NIKo1WaYfKiNbYoRISkLMMGDmKIkgQ7/uW0c=";
+  };
+  buildOptee = lib.makeOverridable ({ version ? null
+                                    , src ? null
+                                    , platform
+                                    , extraMakeFlags ? [ ]
+                                    , extraMeta ? { }
+                                    , ...
+                                    }@args:
+    let
+      inherit (stdenv.hostPlatform) is32bit is64bit;
+      taTarget = {
+        "arm" = "ta_arm32";
+        "arm64" = "ta_arm64";
+      }.${stdenv.hostPlatform.linuxArch};
+    in
+    stdenv.mkDerivation ({
+      pname = "optee-os-${platform}";
+
+      version = if src == null then defaultVersion else version;
+
+      src = if src == null then defaultSrc else src;
+
+      postPatch = ''
+        patchShebangs $(find -type d -name scripts -printf '%p ')
+      '';
+
+      outputs = [ "out" "devkit" ];
+
+      strictDeps = true;
+
+      depsBuildBuild = [ pkgsBuildBuild.stdenv.cc ];
+
+      nativeBuildInputs = [
+        dtc
+        (pkgsBuildBuild.python3.withPackages (p: with p; [ pyelftools cryptography ]))
+      ];
+
+      makeFlags = [ "O=out" "PLATFORM=${platform}" "CFG_USER_TA_TARGETS=${taTarget}" ] ++
+        (lib.optionals (is32bit) [
+          "CFG_ARM32_core=y"
+          "CROSS_COMPILE32=${stdenv.cc.targetPrefix}"
+        ]) ++
+        (lib.optionals (is64bit) [
+          "CFG_ARM64_core=y"
+          "CROSS_COMPILE64=${stdenv.cc.targetPrefix}"
+        ]) ++
+        extraMakeFlags;
+
+      installPhase = ''
+        runHook preInstall
+
+        mkdir -p $out
+        cp out/core/{tee.elf,tee-pageable_v2.bin,tee.bin,tee-header_v2.bin,tee-pager_v2.bin,tee-raw.bin} $out
+        cp -r out/export-${taTarget} $devkit
+
+        runHook postInstall
+      '';
+
+      meta = with lib; {
+        description = "A Trusted Execution Environment for ARM";
+        homepage = "https://github.com/OP-TEE/optee_os";
+        changelog = "https://github.com/OP-TEE/optee_os/blob/${defaultVersion}/CHANGELOG.md";
+        license = licenses.bsd2;
+        maintainers = [ maintainers.jmbaur ];
+      } // extraMeta;
+    } // removeAttrs args [ "extraMeta" ]));
+in
+{
+  inherit buildOptee;
+
+  opteeQemuArm = buildOptee {
+    platform = "vexpress";
+    extraMakeFlags = [ "PLATFORM_FLAVOR=qemu_virt" ];
+    extraMeta.platforms = [ "armv7l-linux" ];
+  };
+
+  opteeQemuAarch64 = buildOptee {
+    platform = "vexpress";
+    extraMakeFlags = [ "PLATFORM_FLAVOR=qemu_armv8a" ];
+    extraMeta.platforms = [ "aarch64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 76ae6887771e..e3a243196e6d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8397,6 +8397,12 @@ with pkgs;
 
   optee-client = callPackage ../misc/optee-client { };
 
+  inherit (callPackage ../misc/optee-os { })
+    buildOptee
+    opteeQemuArm
+    opteeQemuAarch64
+    ;
+
   pactorio = callPackage ../development/tools/pactorio {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
