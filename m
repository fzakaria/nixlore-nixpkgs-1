From: "wattmto" <dev@wattmto.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] macskk: Add passthru.updateScript
Date: Fri, 07 Mar 2025 11:26:23 +0000
Message-ID: <387878.patch.0c28c9fee063@nixpkgs.nixlore.dev>
In-Reply-To: <387878@nixpkgs.nixlore.dev>
References: <387878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387878/commits/0c28c9fee063e2b784c1fba2dd76e2e2e0d57005
X-GitHub-Login: wattmto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/macskk/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ma/macskk/package.nix b/pkgs/by-name/ma/macskk/package.nix
index c366d41a76fe..b18ead7eff50 100644
--- a/pkgs/by-name/ma/macskk/package.nix
+++ b/pkgs/by-name/ma/macskk/package.nix
@@ -6,6 +6,7 @@
   cpio,
   xar,
   darwin,
+  nix-update-script,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -46,6 +47,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Yet Another macOS SKK Input Method";
     homepage = "https://github.com/mtgto/macSKK";
