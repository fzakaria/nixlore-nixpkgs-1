From: "sarahec" <sarahec@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] code-cursor: fix update script
Date: Thu, 19 Sep 2024 17:46:46 +0000
Message-ID: <343078.patch.637d3ef7ee54@nixpkgs.nixlore.dev>
In-Reply-To: <343078@nixpkgs.nixlore.dev>
References: <343078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343078/commits/637d3ef7ee54a69ca0e4956b1f041b8b0fde44d6
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/code-cursor/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
index a2f9a62ce378..ac9ef59030c5 100644
--- a/pkgs/by-name/co/code-cursor/package.nix
+++ b/pkgs/by-name/co/code-cursor/package.nix
@@ -59,7 +59,7 @@ stdenvNoCC.mkDerivation {
         latestLinux="$(curl -s https://download.todesktop.com/${appKey}/latest-linux.yml)"
         version="$(echo "$latestLinux" | yq -r .version)"
         filename="$(echo "$latestLinux" | yq -r '.files[] | .url | select(. | endswith(".AppImage"))')"
-        update-source-version cursor "$version" "" "https://download.todesktop.com/${appKey}/$filename" --source-key=src.src
+        update-source-version code-cursor "$version" "" "https://download.todesktop.com/${appKey}/$filename" --source-key=src.src
       '';
     });
   };
