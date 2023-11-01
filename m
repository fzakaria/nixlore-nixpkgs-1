From: "Pavel Sobolev" <paveloom@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio-plugins.obs-teleport: 0.6.6 -> 0.7.0
Date: Wed, 01 Nov 2023 13:13:05 +0000
Message-ID: <264809.patch.ab2f63672da2@nixpkgs.nixlore.dev>
In-Reply-To: <264809@nixpkgs.nixlore.dev>
References: <264809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264809/commits/ab2f63672da278986815bddb87c015636b2d6726
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/obs-teleport/default.nix          | 38 ++++++++++++-------
 1 file changed, 25 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-teleport/default.nix b/pkgs/applications/video/obs-studio/plugins/obs-teleport/default.nix
index c7ee1d4f2598..45199cb4bf3b 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-teleport/default.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-teleport/default.nix
@@ -1,33 +1,42 @@
-{ buildGoModule
+{ lib
+, buildGoModule
 , fetchFromGitHub
-, lib
-, libjpeg
 , nix-update-script
+
+, libjpeg_turbo
 , obs-studio
 }:
 
 buildGoModule rec {
   pname = "obs-teleport";
-  version = "0.6.6";
+  version = "0.7.0";
 
   src = fetchFromGitHub {
     owner = "fzwoch";
     repo = "obs-teleport";
     rev = version;
-    sha256 = "sha256-fDLe1GbLZb/rXLiTtvcMqfQo2cG1guDCwLOEf3piPcU=";
+    hash = "sha256-r9j9hePA7MFIECCwHJYLHJMUKmYQrHkJ7FM3LhXGFOY=";
   };
 
-  vendorHash = "sha256-GhIFGnGnwDmuDobMlOWCRFpHTbQlRtJrqXSFwxFydG0=";
+  vendorHash = "sha256-d7Wtc4nrVEf2TA8BI96Vj9BPOgTtfY+1dQVcEsED1ww=";
 
   buildInputs = [
-    libjpeg
+    libjpeg_turbo
     obs-studio
   ];
 
   ldflags = [ "-s" "-w" ];
 
-  CGO_CFLAGS = "-I${obs-studio}/include/obs";
-  CGO_LDFLAGS = "-L${obs-studio}/lib -lobs -lobs-frontend-api";
+  env = {
+    CGO_CFLAGS = toString [
+      "-I${libjpeg_turbo.dev}/include"
+      "-I${obs-studio}/include/obs"
+    ];
+    CGO_LDFLAGS = toString [
+      "-L${libjpeg_turbo}/lib -lturbojpeg"
+      "-L${obs-studio}/lib -lobs -lobs-frontend-api"
+    ];
+  };
 
   buildPhase = ''
     runHook preBuild
@@ -37,9 +46,12 @@ buildGoModule rec {
     runHook postBuild
   '';
 
-  postInstall = ''
-    mkdir -p $out/lib/obs-plugins
-    mv obs-teleport.so $out/lib/obs-plugins
+  installPhase = ''
+    runHook preInstall
+
+    install -D -m 0644 obs-teleport.so -t $out/lib/obs-plugins
+
+    runHook postInstall
   '';
 
   passthru.updateScript = nix-update-script { };
@@ -47,8 +59,8 @@ buildGoModule rec {
   meta = {
     description = "An OBS Studio plugin for an open NDI-like replacement";
     homepage = "https://github.com/fzwoch/obs-teleport";
-    maintainers = [ lib.maintainers.paveloom ];
     license = lib.licenses.gpl2Plus;
     platforms = obs-studio.meta.platforms;
+    maintainers = [ lib.maintainers.paveloom ];
   };
 }
