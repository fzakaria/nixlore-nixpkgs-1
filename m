From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] freedv: provide update script
Date: Fri, 14 Feb 2025 11:44:39 +0000
Message-ID: <382018.patch.9a52b6536002@nixpkgs.nixlore.dev>
In-Reply-To: <382018@nixpkgs.nixlore.dev>
References: <382018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382018/commits/9a52b65360026b3e4496378fa40a7000cf5e01f2
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freedv/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/fr/freedv/package.nix b/pkgs/by-name/fr/freedv/package.nix
index 57e325b268d0..7a01ca62e4c6 100644
--- a/pkgs/by-name/fr/freedv/package.nix
+++ b/pkgs/by-name/fr/freedv/package.nix
@@ -18,6 +18,7 @@
   wxGTK32,
   sioclient,
   pulseSupport ? config.pulseaudio or stdenv.hostPlatform.isLinux,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -75,6 +76,14 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper $out/Applications/FreeDV.app/Contents/MacOS/FreeDV $out/bin/freedv
   '';
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      # avoid pre‐releases
+      "--version-regex"
+      ''^v(\d\.\d\.\d(\.\d)?)$''
+    ];
+  };
+
   meta = {
     homepage = "https://freedv.org/";
     description = "Digital voice for HF radio";
