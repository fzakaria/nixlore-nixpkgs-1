From: =?utf-8?q?Edward_Tj=C3=B6rnhammar?= <ed@cflags.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] storcli2: init at 8.11
Date: Tue, 31 Dec 2024 14:59:58 +0000
Message-ID: <369693.patch.703cc4b1aadb@nixpkgs.nixlore.dev>
In-Reply-To: <369693@nixpkgs.nixlore.dev>
References: <369693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369693/commits/703cc4b1aadbb15a442d928c851542d9508db1d7
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a vendor package from BroadCom. Note that;
StorCLI2 is for SAS4 instrumentation, whereas StorCLI is for SAS3.5
controllers.
---
 pkgs/by-name/st/storcli2/package.nix | 73 ++++++++++++++++++++++++++++
 1 file changed, 73 insertions(+)
 create mode 100644 pkgs/by-name/st/storcli2/package.nix

diff --git a/pkgs/by-name/st/storcli2/package.nix b/pkgs/by-name/st/storcli2/package.nix
new file mode 100644
index 000000000000..c9d121743a28
--- /dev/null
+++ b/pkgs/by-name/st/storcli2/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+  rpmextract,
+  testers,
+}:
+stdenvNoCC.mkDerivation (
+  finalAttrs:
+  let
+    majVer = "8";
+    minVer = "11";
+    relPhs = "14";
+    verCode = "00" + majVer + ".00" + minVer + ".0000.00" + relPhs;
+  in
+  {
+    pname = "storcli";
+    version = majVer + "." + minVer;
+
+    src = fetchzip {
+      url = "https://docs.broadcom.com/docs-and-downloads/host-bus-adapters/host-bus-adapters-common-files/sas_sata_nvme_24g_p${finalAttrs.version}/StorCLI_Avenger_${finalAttrs.version}-${verCode}.zip";
+      hash = "sha256-vztV+Jp+p6nU4q7q8QQIkuL30QsoGj2tyIZp87luhH8=";
+    };
+
+    nativeBuildInputs = [ rpmextract ];
+
+    unpackPhase =
+      let
+        inherit (stdenvNoCC.hostPlatform) system;
+        platforms = {
+          x86_64-linux = "Linux";
+          aarch64-linux = "ARM/Linux";
+        };
+        platform = platforms.${system} or (throw "unsupported system: ${system}");
+      in
+      ''
+        rpmextract $src/Avenger_StorCLI/${platform}/storcli2-${verCode}-1.*.rpm
+      '';
+
+    dontPatch = true;
+    dontConfigure = true;
+    dontBuild = true;
+
+    installPhase = ''
+      install -D ./opt/MegaRAID/storcli2/storcli2 $out/bin/storcli2
+    '';
+
+    # Not needed because the binary is statically linked
+    dontFixup = false;
+
+    passthru.tests = testers.testVersion {
+      package = finalAttrs.finalPackage;
+      command = "${finalAttrs.meta.mainProgram} v";
+      version = verCode;
+    };
+
+    meta = with lib; {
+      # Unfortunately there is no better page for this.
+      # Filter for downloads, set 100 items per page. Sort by newest does not work.
+      # Then search manually for the latest version.
+      homepage = "https://www.broadcom.com/support/download-search?pg=&pf=Host+Bus+Adapters&pn=&pa=&po=&dk=storcli2&pl=&l=false";
+      description = "Storage Command Line Tool";
+      sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+      license = licenses.unfree;
+      maintainers = with maintainers; [ edwtjo ];
+      mainProgram = "storcli2";
+      platforms = [
+        "x86_64-linux"
+        "aarch64-linux"
+      ];
+    };
+  }
+)
