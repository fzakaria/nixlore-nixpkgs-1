From: "purepani" <pani0028@umn.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotnet-sdk: Disables azure telemetry to fix installing packages
Date: Tue, 04 Jun 2024 00:13:07 +0000
Message-ID: <317051.patch.92ead676eeb0@nixpkgs.nixlore.dev>
In-Reply-To: <317051@nixpkgs.nixlore.dev>
References: <317051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317051/commits/92ead676eeb0abf11ce48c552e0854c420fac479
X-GitHub-Login: purepani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dotnet/build-dotnet.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/dotnet/build-dotnet.nix b/pkgs/development/compilers/dotnet/build-dotnet.nix
index 11ece5397166..a36b5f171403 100644
--- a/pkgs/development/compilers/dotnet/build-dotnet.nix
+++ b/pkgs/development/compilers/dotnet/build-dotnet.nix
@@ -103,6 +103,7 @@ mkCommon type rec {
     mv $out/ThirdPartyNotices.txt $out/share/doc/$pname/$version/
 
     ln -s $out/dotnet $out/bin/dotnet
+    wrapProgram "$out/bin/dotnet" --set AZURE_TELEMETRY_DISABLED 1
 
     runHook postInstall
   '';
