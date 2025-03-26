From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] dotnetCorePackages.dotnet_10.sdk: fix fallback packages evaluation
Date: Wed, 26 Mar 2025 21:09:38 +0000
Message-ID: <393510.patch.81d44c100a46@nixpkgs.nixlore.dev>
In-Reply-To: <393510@nixpkgs.nixlore.dev>
References: <393510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393510/commits/81d44c100a46c2bca16ee79c57c9aad9fd410eee
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The -bin packages haven't been backported to 24.11.
---
 pkgs/development/compilers/dotnet/10/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/dotnet/10/default.nix b/pkgs/development/compilers/dotnet/10/default.nix
index 4ddfa0489237..cce5cb599b4b 100644
--- a/pkgs/development/compilers/dotnet/10/default.nix
+++ b/pkgs/development/compilers/dotnet/10/default.nix
@@ -8,5 +8,5 @@ callPackage ../dotnet.nix {
   bootstrapSdkFile = ./bootstrap-sdk.nix;
   allowPrerelease = true;
   depsFile = ./deps.json;
-  fallbackTargetPackages = dotnetCorePackages.sdk_10_0-bin.targetPackages;
+  fallbackTargetPackages = dotnetCorePackages.sdk_10_0.targetPackages;
 }
