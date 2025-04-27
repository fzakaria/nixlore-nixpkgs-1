From: "Xarvex" <dev.ellz6@xarvex.simplelogin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vencord: fixup cp order, does not exist
Date: Sun, 27 Apr 2025 10:00:57 +0000
Message-ID: <402246.patch.7f751922219f@nixpkgs.nixlore.dev>
In-Reply-To: <402246@nixpkgs.nixlore.dev>
References: <402246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402246/commits/7f751922219f9660c8e3b462b15db817a85e1140
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3e759afd5bffe086e40f62bc57105da3de799172)
---
 pkgs/by-name/ve/vencord/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ve/vencord/package.nix b/pkgs/by-name/ve/vencord/package.nix
index b0dbbf1433d9..2615406b4c61 100644
--- a/pkgs/by-name/ve/vencord/package.nix
+++ b/pkgs/by-name/ve/vencord/package.nix
@@ -66,8 +66,8 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    cp package.json $out # Presence is checked by Vesktop.
     cp -r dist/${lib.optionalString buildWebExtension "chromium-unpacked/"} $out
+    cp package.json $out # Presence is checked by Vesktop.
 
     runHook postInstall
   '';
