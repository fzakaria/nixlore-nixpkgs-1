From: "boogiewoogie" <27273554+boogiewoogit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] proton-ge-bin: keep version information in `$steamcompattool/version`
Date: Sun, 10 Nov 2024 20:54:07 +0000
Message-ID: <355066.patch.95be31c1bebf@nixpkgs.nixlore.dev>
In-Reply-To: <355066@nixpkgs.nixlore.dev>
References: <355066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355066/commits/95be31c1bebf1741c16870b304ac10fbf16b67b7
X-GitHub-Login: boogiewoogit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

proton-ge-bin: keep version information in `$steamcompattool/version`

Having full version information in `$steamcompattool/version` doesn't conflict with keeping the up-to-date GE-Proton prefix constant automatically, and it can still provide the info to analysis tools like mangoHUD.
---
 pkgs/by-name/pr/proton-ge-bin/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/pr/proton-ge-bin/package.nix b/pkgs/by-name/pr/proton-ge-bin/package.nix
index 325c6706ab1f..9957b27cc934 100644
--- a/pkgs/by-name/pr/proton-ge-bin/package.nix
+++ b/pkgs/by-name/pr/proton-ge-bin/package.nix
@@ -32,7 +32,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
     sed -i -r 's|GE-Proton[0-9]*-[0-9]*|GE-Proton|' $steamcompattool/compatibilitytool.vdf
     sed -i -r 's|GE-Proton[0-9]*-[0-9]*|GE-Proton|' $steamcompattool/proton
-    sed -i -r 's|GE-Proton[0-9]*-[0-9]*|GE-Proton|' $steamcompattool/version
 
     runHook postBuild
   '';
