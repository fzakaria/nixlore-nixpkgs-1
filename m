From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] goku: add `passthru.updateScript`
Date: Sat, 02 Nov 2024 14:59:36 +0000
Message-ID: <353144.patch.2ba3e897135a@nixpkgs.nixlore.dev>
In-Reply-To: <353144@nixpkgs.nixlore.dev>
References: <353144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353144/commits/2ba3e897135ae2fdb16ec37972ad3ea80ad73fe8
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/goku/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/darwin/goku/default.nix b/pkgs/os-specific/darwin/goku/default.nix
index 339809a9c4a4..a07877b893f0 100644
--- a/pkgs/os-specific/darwin/goku/default.nix
+++ b/pkgs/os-specific/darwin/goku/default.nix
@@ -4,6 +4,7 @@
   fetchurl,
   unzip,
   joker,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -28,6 +29,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   sourceRoot = if stdenv.hostPlatform.isAarch64 then "goku" else ".";
 
+  passthru.updateScript = nix-update-script { };
+
   installPhase = ''
     chmod +x goku
     chmod +x gokuw
