From: "deftdawg" <deftdawg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Patch udev rules typo to enable Joycons
Date: Sun, 26 Jan 2025 09:14:48 +0000
Message-ID: <376922.patch.20a0116fe6fd@nixpkgs.nixlore.dev>
In-Reply-To: <376922@nixpkgs.nixlore.dev>
References: <376922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376922/commits/20a0116fe6fd70ff81ddfb26a26c3367a7895e5f
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

72-yuzu-input.rules udev rules file mistakenly associates it's rules with `*057e:*`, however the devices are actually detected as `*057E*`...  This fix corrects the typo allowing the rules to be properly applied.
---
 pkgs/by-name/to/torzu/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/to/torzu/package.nix b/pkgs/by-name/to/torzu/package.nix
index 06cd23badc4e..3053007acb72 100644
--- a/pkgs/by-name/to/torzu/package.nix
+++ b/pkgs/by-name/to/torzu/package.nix
@@ -221,6 +221,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postInstall = "
     install -Dm444 $src/dist/72-yuzu-input.rules $out/lib/udev/rules.d/72-yuzu-input.rules
+    sed -i 's/057e:/057E:/' $out/lib/udev/rules.d/72-yuzu-input.rules
   ";
 
   meta = {
