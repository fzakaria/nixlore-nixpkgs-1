From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] dotnetCorePackages.dotnet_{8,9,10}.aspnetcore: copy App package only
Date: Thu, 10 Apr 2025 17:34:46 +0000
Message-ID: <397756.patch.a38bbfceadde@nixpkgs.nixlore.dev>
In-Reply-To: <397756@nixpkgs.nixlore.dev>
References: <397756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397756/commits/a38bbfceaddee946b043d6e1cbc899aabe6a5772
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In dotnet 10, aspnetcore-runtime now includes dotnet-runtime as well.
Previously it only included the App package.  This allows the builder to
work with all versions.
---
 pkgs/development/compilers/dotnet/packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/dotnet/packages.nix b/pkgs/development/compilers/dotnet/packages.nix
index f2af52622a13..0ad73f45a886 100644
--- a/pkgs/development/compilers/dotnet/packages.nix
+++ b/pkgs/development/compilers/dotnet/packages.nix
@@ -227,7 +227,7 @@ let
       mkdir "$out"/bin
       ln -s "$out"/share/dotnet/dotnet "$out"/bin/dotnet
 
-      cp -Tr "$src/aspnetcore-runtime-${version}-${targetRid}" "$out"/share/dotnet
+      cp -Tr "$src/aspnetcore-runtime-${version}-${targetRid}"/shared/Microsoft.AspNetCore.App "$out"/share/dotnet/shared/Microsoft.AspNetCore.App
       chmod +w "$out"/share/dotnet/shared
 
       runHook postInstall
