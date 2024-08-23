From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/36] nuget-package-hook: unpack nuspec as lower-case
Date: Fri, 23 Aug 2024 17:54:49 +0000
Message-ID: <336824.patch.a0c5f2662d56@nixpkgs.nixlore.dev>
In-Reply-To: <336824@nixpkgs.nixlore.dev>
References: <336824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336824/commits/a0c5f2662d566b60539668f9d2c1934ce2c4b8dc
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some obscure build things, like in the msbuild package, assume that the
nuspec files are lower-case.
---
 .../compilers/dotnet/nuget-package-hook.sh    | 24 +++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/nuget-package-hook.sh b/pkgs/development/compilers/dotnet/nuget-package-hook.sh
index 272481ba30a0..145080350b6c 100644
--- a/pkgs/development/compilers/dotnet/nuget-package-hook.sh
+++ b/pkgs/development/compilers/dotnet/nuget-package-hook.sh
@@ -1,14 +1,30 @@
 # shellcheck shell=bash disable=SC2154
 
+unpackNupkg() {
+    local -r nupkg="$1" unpacked="$2"
+    local nuspec nuspec_l
+
+    mkdir -p "$unpacked"
+    @unzip@/bin/unzip -nqd "$unpacked" "$nupkg"
+    cd "$unpacked"
+    chmod -R +rw .
+    nuspec=(*.nuspec)
+    nuspec_l="${nuspec,,}"
+    if [[ $nuspec != "$nuspec_l" ]]; then
+        mv "$nuspec" "$nuspec".tmp
+        mv "$nuspec".tmp "$nuspec_l"
+    fi
+    echo {} > .nupkg.metadata
+    cd - >/dev/null
+}
+
 _unpackNugetPackagesInOutput() {
     local -r unpacked="$prefix"/share/nuget/packages/.unpacked
+    local nuspec nuspec_l
     (
         shopt -s nullglob globstar
         for nupkg in "$prefix"/share/nuget/source/**/*.nupkg; do
-            mkdir -p "$unpacked"
-            @unzip@/bin/unzip -qd "$unpacked" "$nupkg"
-            chmod -R +rw "$unpacked"
-            echo {} > "$unpacked"/.nupkg.metadata
+            unpackNupkg "$nupkg" "$unpacked"
             @xmlstarlet@/bin/xmlstarlet \
                 sel -t \
                 -m /_:package/_:metadata \
