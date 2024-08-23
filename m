From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/36] nuget-to-nix: use xmlstarlet instead of xq (yq)
Date: Fri, 23 Aug 2024 17:54:54 +0000
Message-ID: <336824.patch.e6bca73d0144@nixpkgs.nixlore.dev>
In-Reply-To: <336824@nixpkgs.nixlore.dev>
References: <336824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336824/commits/e6bca73d0144bf5d247ec0d241d71343226057a6
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xq has such a long startup time that this significantly improves
performance.
---
 pkgs/build-support/dotnet/nuget-to-nix/default.nix     | 4 ++--
 pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/dotnet/nuget-to-nix/default.nix b/pkgs/build-support/dotnet/nuget-to-nix/default.nix
index 73f3995bb91d..52f5f9906ba1 100644
--- a/pkgs/build-support/dotnet/nuget-to-nix/default.nix
+++ b/pkgs/build-support/dotnet/nuget-to-nix/default.nix
@@ -5,7 +5,7 @@
 , nix
 , coreutils
 , jq
-, yq
+, xmlstarlet
 , curl
 , gnugrep
 , gawk
@@ -21,7 +21,7 @@ runCommandLocal "nuget-to-nix" {
       nix
       coreutils
       jq
-      yq
+      xmlstarlet
       curl
       gnugrep
       gawk
diff --git a/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh b/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh
index 712f3e1a744c..0e241ba536eb 100755
--- a/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh
+++ b/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh
@@ -51,7 +51,7 @@ for package in *; do
   [[ -d "$package" ]] || continue
   cd "$package"
   for version in *; do
-    id=$(xq -r .package.metadata.id "$version"/*.nuspec)
+    id=$(xmlstarlet sel -t -v /_:package/_:metadata/_:id "$version"/*.nuspec)
 
     if grep -qxF "$id.$version.nupkg" "$excluded_list"; then
       continue
