From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ath{10,11,12}k-firmware: init
Date: Tue, 13 May 2025 08:03:15 +0000
Message-ID: <406698.patch.650769993a69@nixpkgs.nixlore.dev>
In-Reply-To: <406698@nixpkgs.nixlore.dev>
References: <406698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406698/commits/650769993a69caf83edc24c80e77bcfba8b29644
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package firmware for newer Qualcomm wireless chipsets supported by
Linaro.
---
 pkgs/by-name/at/ath10k-firmware/package.nix | 11 +++
 pkgs/by-name/at/ath11k-firmware/package.nix | 77 +++++++++++++++++++++
 pkgs/by-name/at/ath12k-firmware/package.nix | 11 +++
 3 files changed, 99 insertions(+)
 create mode 100644 pkgs/by-name/at/ath10k-firmware/package.nix
 create mode 100644 pkgs/by-name/at/ath11k-firmware/package.nix
 create mode 100644 pkgs/by-name/at/ath12k-firmware/package.nix

diff --git a/pkgs/by-name/at/ath10k-firmware/package.nix b/pkgs/by-name/at/ath10k-firmware/package.nix
new file mode 100644
index 000000000000..10c45d1ca158
--- /dev/null
+++ b/pkgs/by-name/at/ath10k-firmware/package.nix
@@ -0,0 +1,11 @@
+{
+  ath11k-firmware,
+}:
+
+ath11k-firmware.mkAthFirmware {
+  athVersion = "ath10k";
+  rev = "ca0916244fb9ae75242585f3bb8397c5732b910c";
+  hash = "sha256-akcdhbRAvGGFs/cje09swpzBRScwhTA7loTsUDi2uC4=";
+  updateFilename = ./package.nix;
+  position = "pkgs/by-name/at/ath10k-firmware:10";
+}
diff --git a/pkgs/by-name/at/ath11k-firmware/package.nix b/pkgs/by-name/at/ath11k-firmware/package.nix
new file mode 100644
index 000000000000..e95403a03fbe
--- /dev/null
+++ b/pkgs/by-name/at/ath11k-firmware/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  fetchFromGitLab,
+  qca-swiss-army-knife,
+  stdenvNoCC,
+  nix-update-script,
+}:
+
+let
+  mkAthFirmware =
+    {
+      athVersion,
+      rev,
+      hash,
+      updateFilename,
+      position ? null,
+    }:
+
+    stdenvNoCC.mkDerivation (finalPackage: {
+      pname = "${athVersion}-firmware";
+      version = lib.substring 0 8 finalPackage.src.rev;
+      inherit athVersion;
+      src = fetchFromGitLab {
+        domain = "git.codelinaro.org";
+        owner = "clo/ath-firmware";
+        repo = "${athVersion}-firmware";
+        inherit rev hash;
+      };
+
+      nativeBuildInputs = [ qca-swiss-army-knife ];
+
+      dontBuild = true;
+      dontInstall = true;
+      doDist = true;
+
+      distPhase = ''
+        runHook preDist
+        mkdir -p $out/lib/firmware/$athVersion
+        touch $out/lib/firmware/WHENCE
+        $athVersion-fw-repo --install $out/lib/firmware
+        if [ ! -s $out/lib/firmware/WHENCE ]; then
+          rm -f $out/lib/firmware/WHENCE
+        fi
+        runHook postDist
+      '';
+
+      passthru = {
+        inherit mkAthFirmware;
+        updateScript = nix-update-script {
+          extraArgs = [
+            "--version=branch=main"
+            "--override-filename"
+            updateFilename
+          ];
+        };
+      };
+
+      meta =
+        {
+          description = "Firmware for ${athVersion} wireless chipsets, maintained by Linaro";
+          homepage = "https://git.codelinaro.org/clo/ath-firmware/${athVersion}-firmware";
+          license = lib.licenses.unfreeRedistributableFirmware;
+          maintainers = with lib.maintainers; [ numinit ];
+          platforms = with lib.platforms; linux;
+        }
+        // lib.optionalAttrs (position != null) {
+          inherit position;
+        };
+    });
+
+in
+mkAthFirmware {
+  athVersion = "ath11k";
+  rev = "1e7cd757828d414f71da82f480696540473bd475";
+  hash = "sha256-QXZHcbMNX0f2RQBrCCYRS3dLU1q/02J3HjnWuv8Oaaw=";
+  updateFilename = ./package.nix;
+}
diff --git a/pkgs/by-name/at/ath12k-firmware/package.nix b/pkgs/by-name/at/ath12k-firmware/package.nix
new file mode 100644
index 000000000000..ec5e2ae32738
--- /dev/null
+++ b/pkgs/by-name/at/ath12k-firmware/package.nix
@@ -0,0 +1,11 @@
+{
+  ath11k-firmware,
+}:
+
+ath11k-firmware.mkAthFirmware {
+  athVersion = "ath12k";
+  rev = "aea9e010506e1960dee1ab2fb87e55390c485cc6";
+  hash = "sha256-2+QM2BH7XupXXMwrJg0whwHYC3WC8Km6zt3iewmBq3Q=";
+  updateFilename = ./package.nix;
+  position = "pkgs/by-name/at/ath12k-firmware:10";
+}
