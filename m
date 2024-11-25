From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/29] dotnet: fix missing targetPackages in source-built sdk packages
Date: Mon, 25 Nov 2024 16:15:05 +0000
Message-ID: <359035.patch.e99213898e0b@nixpkgs.nixlore.dev>
In-Reply-To: <359035@nixpkgs.nixlore.dev>
References: <359035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359035/commits/e99213898e0b15bb7bf703e6e5ae00094eb3d1af
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f9cb431d6d858665c2497eb58072d92e8eb871be)
---
 pkgs/development/compilers/dotnet/packages.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/dotnet/packages.nix b/pkgs/development/compilers/dotnet/packages.nix
index 8ab1c3b72637..606b62ce0cc4 100644
--- a/pkgs/development/compilers/dotnet/packages.nix
+++ b/pkgs/development/compilers/dotnet/packages.nix
@@ -91,7 +91,8 @@ let
       (mkPackage "Microsoft.NETCore.DotNetHost" runtime.version)
       (mkPackage "Microsoft.NETCore.DotNetHostPolicy" runtime.version)
       (mkPackage "Microsoft.NETCore.DotNetHostResolver" runtime.version)
-    ];
+    ]
+    ++ targetPackages.${targetRid};
 
   targetPackages = fallbackTargetPackages // {
     ${targetRid} =
