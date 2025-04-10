From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] dotent/update.sh: ignore new apphost-pack and targeting-pack releases
Date: Thu, 10 Apr 2025 17:34:45 +0000
Message-ID: <397756.patch.be9c47e30185@nixpkgs.nixlore.dev>
In-Reply-To: <397756@nixpkgs.nixlore.dev>
References: <397756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397756/commits/be9c47e30185b5c9c9ba40f873c6c23b34f7ba31
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dotnet/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/dotnet/update.sh b/pkgs/development/compilers/dotnet/update.sh
index c28c7752b8ef..971ae38879f0 100755
--- a/pkgs/development/compilers/dotnet/update.sh
+++ b/pkgs/development/compilers/dotnet/update.sh
@@ -26,7 +26,7 @@ release_platform_attr () {
     local platform="$2"
     local attr="$3"
 
-    jq -r '.[] | select((.rid == "'"$platform"'") and (.name | contains("composite") | not)) | ."'"$attr"'"' <<< "$release_files"
+    jq -r '.[] | select((.rid == "'"$platform"'") and (.name | contains("-composite-") or contains("-pack-") | not)) | ."'"$attr"'"' <<< "$release_files"
 }
 
 platform_sources () {
