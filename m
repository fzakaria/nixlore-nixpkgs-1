From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/36] fetch-nupkg: use helper from nuget-package-hook to unpack
Date: Fri, 23 Aug 2024 17:54:50 +0000
Message-ID: <336824.patch.521b7b5e5f48@nixpkgs.nixlore.dev>
In-Reply-To: <336824@nixpkgs.nixlore.dev>
References: <336824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336824/commits/521b7b5e5f486b8fc7fd4ad9a717fb7262392c50
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/dotnet/fetch-nupkg/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/build-support/dotnet/fetch-nupkg/default.nix b/pkgs/build-support/dotnet/fetch-nupkg/default.nix
index 07f1f2fc617f..abe3d22177ac 100644
--- a/pkgs/build-support/dotnet/fetch-nupkg/default.nix
+++ b/pkgs/build-support/dotnet/fetch-nupkg/default.nix
@@ -43,8 +43,7 @@ let
     unpackPhase = ''
       runHook preUnpack
 
-      unzip -nqd source $src
-      chmod -R +rw source
+      unpackNupkg "$src" source
       cd source
 
       runHook postUnpack
