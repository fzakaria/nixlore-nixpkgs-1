From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] grimblast: add passthru.updateScript
Date: Sun, 15 Dec 2024 03:37:21 +0000
Message-ID: <365291.patch.c6776ca35420@nixpkgs.nixlore.dev>
In-Reply-To: <365291@nixpkgs.nixlore.dev>
References: <365291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365291/commits/c6776ca354202c08fafd4eb075f27049522eeb01
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grimblast/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gr/grimblast/package.nix b/pkgs/by-name/gr/grimblast/package.nix
index 9c2250042009..09e88f1bbcac 100644
--- a/pkgs/by-name/gr/grimblast/package.nix
+++ b/pkgs/by-name/gr/grimblast/package.nix
@@ -13,6 +13,7 @@
   slurp,
   wl-clipboard,
   bash,
+  nix-update-script,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -57,6 +58,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       }"
   '';
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
   meta = with lib; {
     description = "Helper for screenshots within Hyprland, based on grimshot";
     license = licenses.mit;
