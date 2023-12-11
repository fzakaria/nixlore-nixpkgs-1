From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/41] Sign the kernel
Date: Mon, 11 Dec 2023 15:09:22 +0000
Message-ID: <273567.patch.d33eda0e1589@nixpkgs.nixlore.dev>
In-Reply-To: <273567@nixpkgs.nixlore.dev>
References: <273567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273567/commits/d33eda0e158968def0d612045796e1ac95b3930b
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/cd-dvd/iso-image.nix | 23 +++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
index c242169db0ae..66a06e5ba840 100644
--- a/nixos/modules/installer/cd-dvd/iso-image.nix
+++ b/nixos/modules/installer/cd-dvd/iso-image.nix
@@ -37,6 +37,27 @@ let
     )
   ;
 
+  signFile = file: let
+    name = baseNameOf file;
+    signDrv = pkgs.runCommand "${name}-signed" { nativeBuildInputs = [ pkgs.buildPackages.sbsigntool ]; } ''
+      mkdir -p $out
+      sbsign \
+        --cert ${config.secureboot.signingCertificate} \
+        --output $out/${name} \
+        ${optionalString (config.secureboot.privateKeyFile != null) "--key ${config.secureboot.privateKeyFile}"} \
+        ${file}
+    '';
+    verifyDrv = pkgs.runCommand "${name}-signed-verified" {
+      nativeBuildInputs = [ pkgs.buildPackages.sbsigntool ];
+      passthru.unsigned = file;
+    } ''
+      sbverify --cert ${config.secureboot.signingCertificate} ${signDrv}/${name}
+      mkdir -p $out
+      cp -L ${signDrv}/${name} $out/
+    '';
+  in "${verifyDrv}/${name}";
+  maybeSignFile = file: if config.secureboot.signingCertificate == null then file else signFile file;
+
   /**
    * Builds the default options.
    */
@@ -878,7 +899,7 @@ in
     # store on the CD.
     isoImage.contents =
       [
-        { source = config.boot.kernelPackages.kernel + "/" + config.system.boot.loader.kernelFile;
+        { source = maybeSignFile (config.boot.kernelPackages.kernel + "/" + config.system.boot.loader.kernelFile);
           target = "/boot/" + config.system.boot.loader.kernelFile;
         }
         { source = config.system.build.initialRamdisk + "/" + config.system.boot.loader.initrdFile;
