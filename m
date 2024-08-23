From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/36] dotnet-sdk-setup-hook: fix _linkPackages when src is empty
Date: Fri, 23 Aug 2024 17:54:44 +0000
Message-ID: <336824.patch.bfa7bef5ec56@nixpkgs.nixlore.dev>
In-Reply-To: <336824@nixpkgs.nixlore.dev>
References: <336824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336824/commits/bfa7bef5ec56243d2897ecbcda5872bb3c8ad22c
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/dotnet/dotnet-sdk-setup-hook.sh       | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/dotnet-sdk-setup-hook.sh b/pkgs/development/compilers/dotnet/dotnet-sdk-setup-hook.sh
index 770b5abec6f6..a4663075af69 100644
--- a/pkgs/development/compilers/dotnet/dotnet-sdk-setup-hook.sh
+++ b/pkgs/development/compilers/dotnet/dotnet-sdk-setup-hook.sh
@@ -18,11 +18,14 @@ _linkPackages() {
     local dir
     local x
 
-    for x in "$src"/*/*; do
-        dir=$dest/$(basename "$(dirname "$x")")
-        mkdir -p "$dir"
-        ln -s "$x" "$dir"/
-    done
+    (
+        shopt -s nullglob
+        for x in "$src"/*/*; do
+            dir=$dest/$(basename "$(dirname "$x")")
+            mkdir -p "$dir"
+            ln -s "$x" "$dir"/
+        done
+    )
 }
 
 createNugetDirs() {
