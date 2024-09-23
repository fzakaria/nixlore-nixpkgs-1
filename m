From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] dotnet: infrastructure improvements
Date: Mon, 23 Sep 2024 14:42:24 +0000
Message-ID: <336824.c2368494902@nixpkgs.nixlore.dev>
In-Reply-To: <336824@nixpkgs.nixlore.dev>
References: <336824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336824#issuecomment-2368494902
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah yeah, I think this is the way to go:
```
commit 7e5015015a600a3e35e2835c939bebb3acc6b57c
Author: David McFarland <corngood@gmail.com>
Date:   Mon Sep 23 11:40:03 2024 -0300

    dotnet: remove nuget-package-hook from runtime packages

diff --git a/pkgs/development/compilers/dotnet/common.nix b/pkgs/development/compilers/dotnet/common.nix
index dea6c8c405a7..0d0dc66514fb 100644
--- a/pkgs/development/compilers/dotnet/common.nix
+++ b/pkgs/development/compilers/dotnet/common.nix
@@ -45,7 +45,9 @@ stdenv.mkDerivation (
         inherit lndir xmlstarlet;
       });
 
-    propagatedBuildInputs = (args.propagatedBuildInputs or [ ]) ++ [ nugetPackageHook ];
+    propagatedBuildInputs =
+      (args.propagatedBuildInputs or [ ])
+      ++ lib.optional (type == "sdk") nugetPackageHook;
 
     nativeBuildInputs = (args.nativeBuildInputs or [ ]) ++ [ installShellFiles ];
 ```
This removes a bunch of stuff from the `ArchiSteamFarm` closure.
