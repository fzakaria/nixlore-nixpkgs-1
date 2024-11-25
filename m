From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/29] dotnet/update.sh: nix-hash -> nix hash convert
Date: Mon, 25 Nov 2024 16:15:07 +0000
Message-ID: <359035.patch.3d250dc97965@nixpkgs.nixlore.dev>
In-Reply-To: <359035@nixpkgs.nixlore.dev>
References: <359035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359035/commits/3d250dc979653175ce342f2fc8a0c24c5e6998f5
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 193378ead289f55648c17b84226827bfcc21e5e2)
---
 pkgs/development/compilers/dotnet/update.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/update.sh b/pkgs/development/compilers/dotnet/update.sh
index 8598f1f5d783..b7ebe92c0841 100755
--- a/pkgs/development/compilers/dotnet/update.sh
+++ b/pkgs/development/compilers/dotnet/update.sh
@@ -40,7 +40,7 @@ platform_sources () {
 
         [[ -z "$url" || -z "$hash" ]] && continue
 
-        hash=$(nix-hash --to-sri --type sha512 "$hash")
+        hash=$(nix hash convert --to sri --hash-algo sha512 "$hash")
 
         echo "      $rid = {
         url = \"$url\";
@@ -63,7 +63,7 @@ generate_package_list() {
             echo "Failed to fetch hash for $url" >&2
             exit 1
         fi
-        hash=$(nix-hash --to-sri --type sha256 "$hash")
+        hash=$(nix hash convert --to sri --hash-algo sha256 "$hash")
 
         echo "$indent(fetchNupkg { pname = \"${pkg}\"; version = \"${version}\"; hash = \"${hash}\"; })"
     done
