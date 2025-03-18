From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nuget-to-json: stop hiding curl errors
Date: Tue, 18 Mar 2025 10:58:43 +0000
Message-ID: <390928.patch.5918547a6feb@nixpkgs.nixlore.dev>
In-Reply-To: <390928@nixpkgs.nixlore.dev>
References: <390928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390928/commits/5918547a6feb58a3b93d4005d0b69d92d1374405
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2afe69aeebe6b6deb7de91f326b9149f608645ca)
---
 pkgs/by-name/nu/nuget-to-json/nuget-to-json.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/nu/nuget-to-json/nuget-to-json.sh b/pkgs/by-name/nu/nuget-to-json/nuget-to-json.sh
index 3df04c06aff8..a40510ba1fcc 100755
--- a/pkgs/by-name/nu/nuget-to-json/nuget-to-json.sh
+++ b/pkgs/by-name/nu/nuget-to-json/nuget-to-json.sh
@@ -37,7 +37,7 @@ for index in "${sources[@]}"; do
     remote_sources+=("$index")
 
     base_address=$(
-        curl --compressed --netrc -fsL "$index" |
+        curl --compressed --netrc -fsSL "$index" |
             jq -r '.resources[] | select(."@type" == "PackageBaseAddress/3.0.0")."@id"'
     )
     if [[ ! "$base_address" == */ ]]; then
