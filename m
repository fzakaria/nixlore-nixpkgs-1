From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] wasabibackend: add update script
Date: Mon, 02 Dec 2024 21:51:42 +0000
Message-ID: <361232.patch.841482e6f28a@nixpkgs.nixlore.dev>
In-Reply-To: <361232@nixpkgs.nixlore.dev>
References: <361232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361232/commits/841482e6f28a09dc10b1235f98adfe331f5bcd4d
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wasabibackend/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/wasabibackend/package.nix b/pkgs/by-name/wa/wasabibackend/package.nix
index 95ef9dc32389..63343fc7cd80 100644
--- a/pkgs/by-name/wa/wasabibackend/package.nix
+++ b/pkgs/by-name/wa/wasabibackend/package.nix
@@ -6,6 +6,7 @@
   dotnetCorePackages,
   zlib,
   openssl,
+  nix-update-script,
   nixosTests,
 }:
 buildDotnetModule rec {
@@ -45,8 +46,11 @@ buildDotnetModule rec {
     mv $out/bin/WalletWasabi.Backend $out/bin/WasabiBackend
   '';
 
-  passthru.tests = {
-    inherit (nixosTests) wasabibackend;
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = {
+      inherit (nixosTests) wasabibackend;
+    };
   };
 
   meta = {
