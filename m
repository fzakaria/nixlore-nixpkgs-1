From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] termscp: add version check
Date: Tue, 12 Nov 2024 20:05:20 +0000
Message-ID: <355503.patch.3c3138d2f203@nixpkgs.nixlore.dev>
In-Reply-To: <355503@nixpkgs.nixlore.dev>
References: <355503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355503/commits/3c3138d2f203cd79fc8cd60248aa02fa8b6601cf
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/termscp/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/tools/networking/termscp/default.nix b/pkgs/tools/networking/termscp/default.nix
index d48c284109de..f06b89a973de 100644
--- a/pkgs/tools/networking/termscp/default.nix
+++ b/pkgs/tools/networking/termscp/default.nix
@@ -11,6 +11,7 @@
   Foundation,
   Security,
   samba,
+  versionCheckHook,
   nix-update-script,
 }:
 
@@ -54,6 +55,11 @@ rustPlatform.buildRustPackage rec {
     ]
   );
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
   checkFeatures = [ "isolated-tests" ];
   checkFlags = [
     # requires networking
