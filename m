From: "Prunkles" <prunkles.dreemurr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nuget-to-nix: Add `/` before `base_address` for better nuget implementation support
Date: Sat, 30 Dec 2023 10:23:26 +0000
Message-ID: <277702.patch.4186be150a43@nixpkgs.nixlore.dev>
In-Reply-To: <277702@nixpkgs.nixlore.dev>
References: <277702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277702/commits/4186be150a43d013310065431c122b3d28481a4c
X-GitHub-Login: Prunkles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some NuGet implementations, i.e. BaGet (https://github.com/loic-sharma/BaGet) do not put a trailing slash in paths from the index, forming wrong urls (like `https://baget.example.com/v3/packagemy.package.name/....nupkg`, with that squashed `packagemy.package.name` instead of `package/my.package.name`).
While the nuget.org itself is resistant to multiple slashes in paths (like `https://api.nuget.org/v3-flatcontainer//my.package.name/....nupkg`) (and I guess the majority of implementations too), so we can put extra `/` to ensure it will work in any case.
---
 pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh b/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh
index 34c42929857d..e36d27942e5a 100755
--- a/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh
+++ b/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh
@@ -26,9 +26,11 @@ mapfile -t sources < <(dotnet nuget list source --format short | awk '/^E / { pr
 declare -A base_addresses
 
 for index in "${sources[@]}"; do
-  base_addresses[$index]=$(
+  base_address=$(
     curl --compressed --netrc -fsL "$index" | \
       jq -r '.resources[] | select(."@type" == "PackageBaseAddress/3.0.0")."@id"')
+  base_address="${base_address%/}" # Remove a trailing slash if exists
+  base_addresses[$index]="$base_address"
 done
 
 echo "{ fetchNuGet }: ["
@@ -45,7 +47,7 @@ for package in *; do
 
     used_source="$(jq -r '.source' "$version"/.nupkg.metadata)"
     for source in "${sources[@]}"; do
-      url="${base_addresses[$source]}$package/$version/$package.$version.nupkg"
+      url="${base_addresses[$source]}/$package/$version/$package.$version.nupkg"
       if [[ "$source" == "$used_source" ]]; then
         sha256="$(nix-hash --type sha256 --flat --base32 "$version/$package.$version".nupkg)"
         found=true
