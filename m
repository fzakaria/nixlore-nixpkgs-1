From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] alsa-ucm-conf: check for unattended exec directives
Date: Sat, 22 Mar 2025 10:24:44 +0000
Message-ID: <392058.patch.a7f9329ad2fc@nixpkgs.nixlore.dev>
In-Reply-To: <392058@nixpkgs.nixlore.dev>
References: <392058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392058/commits/a7f9329ad2fcf38a4eb61adb1deecec738fc7983
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alsa-ucm-conf/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/al/alsa-ucm-conf/package.nix b/pkgs/by-name/al/alsa-ucm-conf/package.nix
index f55d896b33d2..d414b65db9f0 100644
--- a/pkgs/by-name/al/alsa-ucm-conf/package.nix
+++ b/pkgs/by-name/al/alsa-ucm-conf/package.nix
@@ -20,6 +20,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   };
 
   dontBuild = true;
+  doInstallCheck = true;
 
   installPhase = ''
     runHook preInstall
@@ -40,6 +41,17 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    if grep -E -r '\<exec\>\s+"-?/s?bin/' "$out"; then
+      echo found at least one unattended exec directive >&2
+      exit 1
+    fi
+
+    runHook postInstallCheck
+  '';
+
   passthru = {
     tests = { inherit alsa-lib; };
     updateScript = nix-update-script {
