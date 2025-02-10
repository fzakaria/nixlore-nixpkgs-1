From: "laalsaas" <laalsaas@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] matomo: fix postFixup
Date: Mon, 10 Feb 2025 15:41:09 +0000
Message-ID: <380924.patch.abb123fed9aa@nixpkgs.nixlore.dev>
In-Reply-To: <380924@nixpkgs.nixlore.dev>
References: <380924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380924/commits/abb123fed9aa2eeb808b0e879d7cb605c2939dea
X-GitHub-Login: laalsaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

matomo started to use sha265 hashes upstream
---
 pkgs/by-name/ma/matomo/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/matomo/package.nix b/pkgs/by-name/ma/matomo/package.nix
index ba607cbd1c1f..ac0cc2633fc8 100644
--- a/pkgs/by-name/ma/matomo/package.nix
+++ b/pkgs/by-name/ma/matomo/package.nix
@@ -81,7 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
     for f in $filesToFix; do
       if [ -f "$f" ]; then
         length="$(wc -c "$f" | cut -d' ' -f1)"
-        hash="$(md5sum "$f" | cut -d' ' -f1)"
+        hash="$(sha256sum "$f" | cut -d' ' -f1)"
         sed -i "s:\\(\"$f\"[^(]*(\\).*:\\1\"$length\", \"$hash\"),:g" config/manifest.inc.php
       else
         echo "INFO(files-to-fix): $f does not exist in this version"
