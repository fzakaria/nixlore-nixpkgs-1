From: "GGG" <gggkiller2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] dafny: upgrade to .NET 8
Date: Sat, 04 Jan 2025 16:17:39 +0000
Message-ID: <370891.patch.7c17d449c6b0@nixpkgs.nixlore.dev>
In-Reply-To: <370891@nixpkgs.nixlore.dev>
References: <370891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370891/commits/7c17d449c6b0d2ec49fd798452af27de404ed7bd
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4d1c3d85347cc703cf4e21fa5238f86114684842)
---
 pkgs/by-name/da/dafny/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/da/dafny/package.nix b/pkgs/by-name/da/dafny/package.nix
index 54f88b7b36c6..6ff063fdc4b5 100644
--- a/pkgs/by-name/da/dafny/package.nix
+++ b/pkgs/by-name/da/dafny/package.nix
@@ -65,11 +65,18 @@ buildDotnetModule rec {
       # frameworks, you must specify the framework for the published
       # application."
       substituteInPlace Source/DafnyRuntime/DafnyRuntime.csproj \
-        --replace-warn TargetFrameworks TargetFramework \
-        --replace-warn "netstandard2.0;net452" net6.0
+        --replace-fail TargetFrameworks TargetFramework \
+        --replace-fail "netstandard2.0;net452" net8.0
+
+      for f in Source/**/*.csproj ; do
+        [[ "$f" == "Source/DafnyRuntime/DafnyRuntime.csproj" ]] && continue;
+
+        substituteInPlace $f \
+          --replace-fail net6.0 net8.0
+      done
     '';
 
-  dotnet-sdk = dotnetCorePackages.sdk_6_0;
+  dotnet-sdk = dotnetCorePackages.sdk_8_0;
   nativeBuildInputs = [ jdk11 ];
   nugetDeps = ./deps.json;
 
