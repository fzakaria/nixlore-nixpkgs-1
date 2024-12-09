From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] kryptor: .NET 6 -> 8
Date: Mon, 09 Dec 2024 16:18:15 +0000
Message-ID: <363629.patch.23d1d5c8be0b@nixpkgs.nixlore.dev>
In-Reply-To: <363629@nixpkgs.nixlore.dev>
References: <363629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363629/commits/23d1d5c8be0b100277e49f458df8a171efbec382
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kr/kryptor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/kr/kryptor/package.nix b/pkgs/by-name/kr/kryptor/package.nix
index 27e0a1946f10..9e56a015a911 100644
--- a/pkgs/by-name/kr/kryptor/package.nix
+++ b/pkgs/by-name/kr/kryptor/package.nix
@@ -16,13 +16,13 @@ buildDotnetModule rec {
     hash = "sha256-BxUmDzmfvRelQDHb5uLcQ2YPL7ClxZNFGm/gQoDK8t8=";
   };
 
-  dotnet-sdk = dotnetCorePackages.sdk_6_0;
+  dotnet-sdk = dotnetCorePackages.sdk_8_0;
   projectFile = "src/Kryptor.sln";
   nugetDeps = ./deps.nix;
 
   executables = [ "kryptor" ];
 
-  dotnetFlags = [ ];
+  dotnetFlags = [ "-p:TargetFramework=net8.0" ];
 
   meta = {
     changelog = "https://github.com/samuel-lucas6/Kryptor/releases/tag/v${version}";
