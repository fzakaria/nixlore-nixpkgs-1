From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nuget-to-json: use --netrc-optional for curl
Date: Tue, 18 Mar 2025 10:58:44 +0000
Message-ID: <390928.patch.36721b0f8acd@nixpkgs.nixlore.dev>
In-Reply-To: <390928@nixpkgs.nixlore.dev>
References: <390928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390928/commits/36721b0f8acd9dbfc18d30198f185fd211ab87ff
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: #389194
(cherry picked from commit 7a36c0ef0b08e07afec4f5300956941db2945efa)
---
 pkgs/by-name/nu/nuget-to-json/nuget-to-json.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/nu/nuget-to-json/nuget-to-json.sh b/pkgs/by-name/nu/nuget-to-json/nuget-to-json.sh
index a40510ba1fcc..c4c5a8d9456b 100755
--- a/pkgs/by-name/nu/nuget-to-json/nuget-to-json.sh
+++ b/pkgs/by-name/nu/nuget-to-json/nuget-to-json.sh
@@ -37,7 +37,7 @@ for index in "${sources[@]}"; do
     remote_sources+=("$index")
 
     base_address=$(
-        curl --compressed --netrc -fsSL "$index" |
+        curl --compressed --netrc-optional -fsSL "$index" |
             jq -r '.resources[] | select(."@type" == "PackageBaseAddress/3.0.0")."@id"'
     )
     if [[ ! "$base_address" == */ ]]; then
