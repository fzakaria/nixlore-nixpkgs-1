From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/21] libadwaita: passthru outputBin as `bin`
Date: Fri, 20 Jun 2025 13:11:21 +0000
Message-ID: <418439.patch.1e9ac262c0fd@nixpkgs.nixlore.dev>
In-Reply-To: <418439@nixpkgs.nixlore.dev>
References: <418439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418439/commits/1e9ac262c0fd625113a853c7a564bd9c94e4dfd5
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libadwaita/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/libadwaita/package.nix b/pkgs/by-name/li/libadwaita/package.nix
index 3dfd38cd4cad..55b2a33b0d61 100644
--- a/pkgs/by-name/li/libadwaita/package.nix
+++ b/pkgs/by-name/li/libadwaita/package.nix
@@ -121,6 +121,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
+    passthru.bin = finalAttrs.finalPackage.${finalAttrs.outputBin}; # fix lib.getExe
     updateScript = gnome.updateScript {
       packageName = finalAttrs.pname;
     };
