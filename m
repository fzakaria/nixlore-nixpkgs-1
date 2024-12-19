From: "GGG" <gggkiller2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nuget-to-json: fix tools not being added to the lockfile
Date: Thu, 19 Dec 2024 15:25:00 +0000
Message-ID: <366574.patch.313f7061052d@nixpkgs.nixlore.dev>
In-Reply-To: <366574@nixpkgs.nixlore.dev>
References: <366574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366574/commits/313f7061052d1f21f3b5e45ce958a062bb5ce687
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nuget-to-json/nuget-to-json.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/nu/nuget-to-json/nuget-to-json.sh b/pkgs/by-name/nu/nuget-to-json/nuget-to-json.sh
index ff29f414d5b9..b2b051398b25 100755
--- a/pkgs/by-name/nu/nuget-to-json/nuget-to-json.sh
+++ b/pkgs/by-name/nu/nuget-to-json/nuget-to-json.sh
@@ -62,7 +62,7 @@ done
             fi
 
             # packages in the nix store should have an empty metadata file
-            used_source="$(jq -r '.source // ""' "$version"/.nupkg.metadata)"
+            used_source="$(jq -r 'if has("source") then .source else "" end' "$version"/.nupkg.metadata)"
             found=false
 
             if [[ -z "$used_source" || -d "$used_source" ]]; then
