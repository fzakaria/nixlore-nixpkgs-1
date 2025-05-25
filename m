From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] rofi-emoji: add update script
Date: Sun, 25 May 2025 08:24:10 +0000
Message-ID: <410737.patch.559b28ce6ed0@nixpkgs.nixlore.dev>
In-Reply-To: <410737@nixpkgs.nixlore.dev>
References: <410737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410737/commits/559b28ce6ed0673f2f0a69d148a71e73af0ad420
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rofi-emoji/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ro/rofi-emoji/package.nix b/pkgs/by-name/ro/rofi-emoji/package.nix
index 12e7b1554cb6..ba348e52e598 100644
--- a/pkgs/by-name/ro/rofi-emoji/package.nix
+++ b/pkgs/by-name/ro/rofi-emoji/package.nix
@@ -19,6 +19,8 @@
   waylandSupport ? true,
   wl-clipboard,
   wtype,
+
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (final: {
@@ -68,6 +70,8 @@ stdenv.mkDerivation (final: {
     rofi-unwrapped
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Emoji selector plugin for Rofi";
     homepage = "https://github.com/Mange/rofi-emoji";
