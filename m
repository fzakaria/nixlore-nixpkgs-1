From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nuget-to-nix: make code generation follow nixfmt rules
Date: Sat, 06 Jul 2024 14:18:08 +0000
Message-ID: <325053.patch.33667be57264@nixpkgs.nixlore.dev>
In-Reply-To: <325053@nixpkgs.nixlore.dev>
References: <325053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325053/commits/33667be57264f5076183f8a9fc5e11fb16c11f3a
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dotnet/nuget-to-nix/nuget-to-nix.sh              | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh b/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh
index 8cfbf649ad96..dd2a82316d6c 100755
--- a/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh
+++ b/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh
@@ -42,7 +42,8 @@ for index in "${sources[@]}"; do
     base_addresses[$index]="$base_address"
 done
 
-echo "{ fetchNuGet }: ["
+echo "{ fetchNuGet }:"
+echo "["
 
 cd "$pkgs"
 for package in *; do
@@ -90,11 +91,14 @@ for package in *; do
       exit 1
     fi
 
+    echo "  (fetchNuGet {"
+    echo "    pname = \"$id\";"
+    echo "    version = \"$version\";"
+    echo "    hash = \"$hash\";"
     if [[ "$source" != https://api.nuget.org/v3/index.json ]]; then
-      echo "  (fetchNuGet { pname = \"$id\"; version = \"$version\"; hash = \"$hash\"; url = \"$url\"; })"
-    else
-      echo "  (fetchNuGet { pname = \"$id\"; version = \"$version\"; hash = \"$hash\"; })"
+      echo "    url = \"$url\";"
     fi
+    echo "  })"
   done
   cd ..
 done
