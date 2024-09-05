From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nuget-to-nix: comply with RFC 0166 when generating .nix files
Date: Thu, 05 Sep 2024 16:26:21 +0000
Message-ID: <339842.patch.6475f7089262@nixpkgs.nixlore.dev>
In-Reply-To: <339842@nixpkgs.nixlore.dev>
References: <339842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339842/commits/6475f708926251a3a1a384e45421af101eb22f89
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 .../build-support/dotnet/nuget-to-nix/nuget-to-nix.sh | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh b/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh
index 902f010a74e6..39b0ece112c7 100755
--- a/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh
+++ b/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh
@@ -43,7 +43,7 @@ for index in "${sources[@]}"; do
     base_addresses[$index]="$base_address"
 done
 
-echo "{ fetchNuGet }: ["
+echo -e "{ fetchNuGet }:\n["
 
 cd "$pkgs"
 for package in *; do
@@ -93,11 +93,14 @@ for package in *; do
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
