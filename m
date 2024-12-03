From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.clr-loader: use correct dotnet sdk in fetch-deps
Date: Tue, 03 Dec 2024 12:47:07 +0000
Message-ID: <361438.patch.c86746d6cfb5@nixpkgs.nixlore.dev>
In-Reply-To: <361438@nixpkgs.nixlore.dev>
References: <361438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361438/commits/c86746d6cfb510a030e49dadfe83e24c6bd0260b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 41c32298f90f15b3b588c412f825ba913b8457f2)
---
 pkgs/development/python-modules/clr-loader/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/clr-loader/default.nix b/pkgs/development/python-modules/clr-loader/default.nix
index 90006a6fe44e..9bb57c046469 100644
--- a/pkgs/development/python-modules/clr-loader/default.nix
+++ b/pkgs/development/python-modules/clr-loader/default.nix
@@ -29,6 +29,7 @@ let
       "example/example.csproj"
     ];
     nugetDeps = ./deps.nix;
+    dotnet-sdk = dotnetCorePackages.sdk_6_0;
   };
 in
 buildPythonPackage {
