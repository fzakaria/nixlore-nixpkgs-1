From: "jiriks74" <jiri@stefka.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] beeper: Use download.beeper.com in update script
Date: Thu, 05 Dec 2024 02:34:37 +0000
Message-ID: <361944.patch.6b9e9f7bde00@nixpkgs.nixlore.dev>
In-Reply-To: <361944@nixpkgs.nixlore.dev>
References: <361944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361944/commits/6b9e9f7bde00abec91913bebb529f20253c6cbe4
X-GitHub-Login: jiriks74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related discussion:
  - https://github.com/NixOS/nixpkgs/pull/361944#issuecomment-2521919969
  - https://github.com/NixOS/nixpkgs/pull/241992#issuecomment-1730304937
---
 pkgs/by-name/be/beeper/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/be/beeper/package.nix b/pkgs/by-name/be/beeper/package.nix
index a71dfe1b3083..c42d4a11f0e6 100644
--- a/pkgs/by-name/be/beeper/package.nix
+++ b/pkgs/by-name/be/beeper/package.nix
@@ -58,8 +58,7 @@ stdenvNoCC.mkDerivation rec {
         set -o errexit
         latestLinux="$(curl -s https://download.todesktop.com/2003241lzgn20jd/latest-linux.yml)"
         version="$(echo "$latestLinux" | yq -r .version)"
-        filename="$(echo "$latestLinux" | yq -r '.files[] | .url | select(. | endswith(".AppImage"))')"
-        update-source-version beeper "$version" "" "https://download.todesktop.com/2003241lzgn20jd/$filename" --source-key=src.src
+        update-source-version beeper "$version" "" "https://download.beeper.com/versions/$version/linux/appImage/x64" --source-key=src.src
       '';
     });
   };
