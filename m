From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/29] netcoredbg: explicitly disable dotnet-runtime
Date: Mon, 25 Nov 2024 16:15:10 +0000
Message-ID: <359035.patch.7fea2bdeae2f@nixpkgs.nixlore.dev>
In-Reply-To: <359035@nixpkgs.nixlore.dev>
References: <359035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359035/commits/7fea2bdeae2f4dc2fb13a52c6e1399ae8b260350
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d9f506c5c35456ea5e49a5ab91593e8c2caf0937)
---
 pkgs/by-name/ne/netcoredbg/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ne/netcoredbg/package.nix b/pkgs/by-name/ne/netcoredbg/package.nix
index 6d091e257b6f..48d62500e116 100644
--- a/pkgs/by-name/ne/netcoredbg/package.nix
+++ b/pkgs/by-name/ne/netcoredbg/package.nix
@@ -43,6 +43,7 @@ let
 
   managed = buildDotnetModule {
     inherit pname version src dotnet-sdk;
+    dotnet-runtime = null;
 
     projectFile = "src/managed/ManagedPart.csproj";
     nugetDeps = ./deps.nix;
