From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sonarr: upgrade to dotnet 8 and 4.0.11.2680 -> 4.0.12.2823
Date: Sat, 08 Feb 2025 16:44:58 +0000
Message-ID: <380045.c2645836918@nixpkgs.nixlore.dev>
In-Reply-To: <380045@nixpkgs.nixlore.dev>
References: <380045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380045#issuecomment-2645836918
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be working fine on 24.11 stable branch using an overlay. Added backport tag.
```diff
diff --git a/flake.nix b/flake.nix
index 1cf1dcc..96ed00e 100644
--- a/flake.nix
+++ b/flake.nix
@@ -4,6 +4,9 @@
   inputs = {
     nixpkgs.url = "nixpkgs/nixos-24.11";
 
+    nixpkgs-sonarr-dotnet8.url = "github:niklaskorz/nixpkgs/sonarr-dotnet8";
+    nixpkgs-sonarr-dotnet8.flake = false;
+
     flake-parts.url = "flake-parts";
     flake-parts.inputs.nixpkgs-lib.follows = "nixpkgs";
 
diff --git a/nixpkgs.nix b/nixpkgs.nix
index e8cfa01..d70169d 100644
--- a/nixpkgs.nix
+++ b/nixpkgs.nix
@@ -13,6 +13,11 @@
           inputs.btrfs-rollback.overlays.default
           (import ./overlays/java-wrappers.nix)
           (import ./overlays/mcactivity.nix)
+          (final: _: {
+            sonarr = final.callPackage (
+              inputs.nixpkgs-sonarr-dotnet8.outPath + "/pkgs/by-name/so/sonarr/package.nix"
+            ) { };
+          })
         ];
 
         config.allowUnfreePredicate =
@@ -26,15 +31,6 @@
             };
           in
           pkg: builtins.hasAttr (lib.getName pkg) allowUnfree;
-
-        # Sonarr uses .NET 6 that is EOL.
-        # https://github.com/NixOS/nixpkgs/issues/360592
-        config.permittedInsecurePackages = [
-          "aspnetcore-runtime-6.0.36"
-          "aspnetcore-runtime-wrapped-6.0.36"
-          "dotnet-sdk-6.0.428"
-          "dotnet-sdk-wrapped-6.0.428"
-        ];
       };
 
       nixpkgsFun = newArgs: import inputs.nixpkgs (nixpkgsArgs // newArgs);
```
