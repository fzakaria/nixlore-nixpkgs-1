From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: switch instances of lib.teams.*.members to the new meta.teams attribute
Date: Sat, 26 Apr 2025 17:38:05 +0000
Message-ID: <400458.c2832466294@nixpkgs.nixlore.dev>
In-Reply-To: <400458@nixpkgs.nixlore.dev>
References: <400458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400458#issuecomment-2832466294
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jopejoe1 I think this should work, it just didn't match any previous use patterns.
```patch
diff --git a/pkgs/build-support/fetchnextcloudapp/default.nix b/pkgs/build-support/fetchnextcloudapp/default.nix
index ccc079b70204..31f35c0568d3 100644
--- a/pkgs/build-support/fetchnextcloudapp/default.nix
+++ b/pkgs/build-support/fetchnextcloudapp/default.nix
@@ -16,6 +16,7 @@
   description ? null,
   homepage ? null,
   maintainers ? [ ],
+  teams ? [ ],
   unpack ? false, # whether to use fetchzip rather than fetchurl
 }:
 applyPatches (
@@ -27,7 +28,7 @@ applyPatches (
         {
           license = lib.licenses.${license};
           longDescription = description;
-          inherit homepage maintainers;
+          inherit homepage maintainers teams;
         }
         // lib.optionalAttrs (description != null) {
           longDescription = description;
```
