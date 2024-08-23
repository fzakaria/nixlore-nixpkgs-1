From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/36] dotnet: use bash instead of tr to downcase package ids
Date: Fri, 23 Aug 2024 17:54:46 +0000
Message-ID: <336824.patch.7f726285b0f5@nixpkgs.nixlore.dev>
In-Reply-To: <336824@nixpkgs.nixlore.dev>
References: <336824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336824/commits/7f726285b0f5f1db3dd6dfc8a7c8b6bda1fcc88b
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dotnet/packages.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/packages.nix b/pkgs/development/compilers/dotnet/packages.nix
index 26f33b19096f..801896f38625 100644
--- a/pkgs/development/compilers/dotnet/packages.nix
+++ b/pkgs/development/compilers/dotnet/packages.nix
@@ -59,10 +59,11 @@ in {
             -m /_:package/_:metadata \
             -v _:id -nl \
             -v _:version -nl \
-            "$package"/*.nuspec \
-            | tr A-Z a-z | (
+            "$package"/*.nuspec | (
             read id
             read version
+            id=''${id,,}
+            version=''${version,,}
             mkdir -p "$packages"/share/nuget/packages/"$id"
             cp -r "$package" "$packages"/share/nuget/packages/"$id"/"$version"
             echo {} > "$packages"/share/nuget/packages/"$id"/"$version"/.nupkg.metadata
