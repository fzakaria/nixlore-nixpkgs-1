From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] picom: add version check hook
Date: Wed, 13 Nov 2024 08:20:04 +0000
Message-ID: <355617.patch.cd518d05b1ce@nixpkgs.nixlore.dev>
In-Reply-To: <355617@nixpkgs.nixlore.dev>
References: <355617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355617/commits/cd518d05b1cee0d34f01e5f5cf11e0d944e9b449
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picom/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/pi/picom/package.nix b/pkgs/by-name/pi/picom/package.nix
index 8a9b9b5cd42c..8a147d53a5a0 100644
--- a/pkgs/by-name/pi/picom/package.nix
+++ b/pkgs/by-name/pi/picom/package.nix
@@ -30,6 +30,7 @@
   xorgproto,
   xwininfo,
   withDebug ? false,
+  versionCheckHook,
   nix-update-script,
 }:
 
@@ -101,6 +102,12 @@ stdenv.mkDerivation (finalAttrs: {
       cp -r ../src $out/
     '';
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  doInstallCheck = true;
+
   passthru = {
     updateScript = nix-update-script { };
   };
