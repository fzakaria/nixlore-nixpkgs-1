From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] linuxPackages_latest.broadcom_sta: add missing phase hooks
Date: Wed, 28 Aug 2024 14:28:45 +0000
Message-ID: <337948.patch.c385d2acf6c6@nixpkgs.nixlore.dev>
In-Reply-To: <337948@nixpkgs.nixlore.dev>
References: <337948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337948/commits/c385d2acf6c6c6acc2407f6883505202eaa90829
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/broadcom-sta/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/os-specific/linux/broadcom-sta/default.nix b/pkgs/os-specific/linux/broadcom-sta/default.nix
index 7f7bd58a01b9..e7911bd99b09 100644
--- a/pkgs/os-specific/linux/broadcom-sta/default.nix
+++ b/pkgs/os-specific/linux/broadcom-sta/default.nix
@@ -54,17 +54,21 @@ stdenv.mkDerivation {
   makeFlags = [ "KBASE=${kernel.dev}/lib/modules/${kernel.modDirVersion}" ];
 
   unpackPhase = ''
+    runHook preUnpack
     sourceRoot=broadcom-sta
     mkdir "$sourceRoot"
     tar xvf "$src" -C "$sourceRoot"
+    runHook postUnpack
   '';
 
   installPhase = ''
+    runHook preInstall
     binDir="$out/lib/modules/${kernel.modDirVersion}/kernel/net/wireless/"
     docDir="$out/share/doc/broadcom-sta/"
     mkdir -p "$binDir" "$docDir"
     cp wl.ko "$binDir"
     cp lib/LICENSE.txt "$docDir"
+    runHook postInstall
   '';
 
   meta = {
