From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/36] add-nuget-deps: use cacert via nativeBuildInputs
Date: Fri, 23 Aug 2024 17:54:55 +0000
Message-ID: <336824.patch.4bb15106d527@nixpkgs.nixlore.dev>
In-Reply-To: <336824@nixpkgs.nixlore.dev>
References: <336824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336824/commits/4bb15106d5275af99d4d21a299c9e1fdf514a170
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/dotnet/add-nuget-deps/default.nix   | 1 +
 pkgs/build-support/dotnet/add-nuget-deps/fetch-deps.sh | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/build-support/dotnet/add-nuget-deps/default.nix b/pkgs/build-support/dotnet/add-nuget-deps/default.nix
index 51a7a7c2ace6..4b1342180ab9 100644
--- a/pkgs/build-support/dotnet/add-nuget-deps/default.nix
+++ b/pkgs/build-support/dotnet/add-nuget-deps/default.nix
@@ -47,6 +47,7 @@ attrs
         let
           pkg' = finalPackage.overrideAttrs (old: {
             buildInputs = attrs.buildInputs or [ ];
+            nativeBuildInputs = old.nativeBuildInputs or [ ] ++ [ cacert ];
             keepNugetConfig = true;
             dontBuild = true;
             doCheck = false;
diff --git a/pkgs/build-support/dotnet/add-nuget-deps/fetch-deps.sh b/pkgs/build-support/dotnet/add-nuget-deps/fetch-deps.sh
index 73963824646d..259208d1bf16 100644
--- a/pkgs/build-support/dotnet/add-nuget-deps/fetch-deps.sh
+++ b/pkgs/build-support/dotnet/add-nuget-deps/fetch-deps.sh
@@ -3,8 +3,6 @@ set -e
 HOME=$NIX_BUILD_TOP/home
 mkdir "$HOME"
 
-export NIX_SSL_CERT_FILE=@cacert@/etc/ssl/certs/ca-bundle.crt
-
 genericBuild
 
 depsFile=$(realpath "${1:-@defaultDepsFile@}")
