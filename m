From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] buildDotnetModule: enable strictDeps by default
Date: Tue, 03 Dec 2024 21:27:47 +0000
Message-ID: <361563.patch.3fdc09ce334a@nixpkgs.nixlore.dev>
In-Reply-To: <361563@nixpkgs.nixlore.dev>
References: <361563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361563/commits/3fdc09ce334a54a97ad6b0cfc0d391ec8dd88e6b
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/dotnet/build-dotnet-module/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
index 7b02b92b3c65..72a7eed3fb7b 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/default.nix
+++ b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
@@ -17,6 +17,7 @@ let
     finalAttrs:
     {
       enableParallelBuilding ? true,
+      strictDeps ? true,
       # Flags to pass to `makeWrapper`. This is done to avoid double wrapping.
       makeWrapperArgs ? [ ],
 
@@ -127,6 +128,7 @@ let
 
       inherit
         enableParallelBuilding
+        strictDeps
         dotnetRestoreFlags
         dotnetBuildFlags
         dotnetTestFlags
