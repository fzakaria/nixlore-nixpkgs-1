From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] buildDotnetModule: remove nugetDeps from derivation args
Date: Tue, 16 Jul 2024 13:19:30 +0000
Message-ID: <327651.patch.0c1f3e6c93d6@nixpkgs.nixlore.dev>
In-Reply-To: <327651@nixpkgs.nixlore.dev>
References: <327651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327651/commits/0c1f3e6c93d63b9fc75feeedc6acaeb35a3d0a9a
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows fetch-deps to work even when the deps file is missing.
---
 pkgs/build-support/dotnet/build-dotnet-module/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
index 4bb9432b1cb3..39e79e026654 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/default.nix
+++ b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
@@ -17,7 +17,7 @@
 , runtimeShellPackage
 }:
 
-{ name ? "${args.pname}-${args.version}"
+{ name ? "${_args.pname}-${_args.version}"
 , pname ? name
 , enableParallelBuilding ? true
 , doCheck ? false
@@ -87,9 +87,11 @@
   # The dotnet runtime to use.
 , dotnet-runtime ? dotnetCorePackages.runtime_6_0
 , ...
-} @ args:
+} @ _args:
 
 let
+  args = removeAttrs _args [ "nugetDeps" ];
+
   projectFiles =
     lib.optionals (projectFile != null) (lib.toList projectFile);
   testProjectFiles =
