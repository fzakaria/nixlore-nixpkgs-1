From: "boogiewoogie" <27273554+boogiewoogit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] proton-ge-bin: keep version information in `$steamcompattool/version`
Date: Mon, 02 Dec 2024 11:15:37 +0000
Message-ID: <361054.patch.8a3b3f90feff@nixpkgs.nixlore.dev>
In-Reply-To: <361054@nixpkgs.nixlore.dev>
References: <361054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361054/commits/8a3b3f90feff621b3bbbc8969665baba75b6a66d
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

proton-ge-bin: keep version information in `$steamcompattool/version`

Having full version information in `$steamcompattool/version` doesn't conflict with keeping the up-to-date GE-Proton prefix constant automatically, and it can still provide the info to analysis tools like mangoHUD.

(cherry picked from commit 95be31c1bebf1741c16870b304ac10fbf16b67b7)
---
 pkgs/by-name/pr/proton-ge-bin/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/pr/proton-ge-bin/package.nix b/pkgs/by-name/pr/proton-ge-bin/package.nix
index 1c7af402c372..c9d54ff40787 100644
--- a/pkgs/by-name/pr/proton-ge-bin/package.nix
+++ b/pkgs/by-name/pr/proton-ge-bin/package.nix
@@ -32,7 +32,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
     sed -i -r 's|GE-Proton[0-9]*-[0-9]*|GE-Proton|' $steamcompattool/compatibilitytool.vdf
     sed -i -r 's|GE-Proton[0-9]*-[0-9]*|GE-Proton|' $steamcompattool/proton
-    sed -i -r 's|GE-Proton[0-9]*-[0-9]*|GE-Proton|' $steamcompattool/version
 
     runHook postBuild
   '';
