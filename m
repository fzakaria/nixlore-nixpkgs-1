From: "emmertex" <emmertex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] immich: 1.119.1 -> 1.120.1
Date: Thu, 07 Nov 2024 22:41:29 +0000
Message-ID: <354083.c2463370542@nixpkgs.nixlore.dev>
In-Reply-To: <354083@nixpkgs.nixlore.dev>
References: <354083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354083#issuecomment-2463370542
X-GitHub-Login: emmertex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding perl back in as removed https://github.com/NixOS/nixpkgs/pull/354083/commits/1df8bd30472fcbf43196bc7123b9fc4b30bec83e
results in a good bulid and all working.  I did not remove exiftool in this test, only re-added perl.

```

Nov 08 09:40:35 nixserver0 immich[1229]: [Nest] 1229  - 11/08/2024, 9:40:35 AM   ERROR [Api:ErrorInterceptor~e6tivfna] Unknown error: Error: Perl must be installed. Please add perl to your $PATH and try again.
Nov 08 09:40:35 nixserver0 immich[1229]: Error: Perl must be installed. Please add perl to your $PATH and try again.
Nov 08 09:40:35 nixserver0 immich[1229]:     at /nix/store/nd9h4qd4a1v0fwp610xkb6baw56vrlry-immich-1.120.1/node_modules/exiftool-vendored/dist/ExifTool.js:106:15
Nov 08 09:40:35 nixserver0 immich[1229]:     at async /nix/store/nd9h4qd4a1v0fwp610xkb6baw56vrlry-immich-1.120.1/node_modules/exiftool-vendored/dist/ExifTool.js:153:17
Nov 08 09:40:35 nixserver0 immich[1229]:     at async f (/nix/store/nd9h4qd4a1v0fwp610xkb6baw56vrlry-immich-1.120.1/node_modules/exiftool-vendored/dist/ExifTool.js:401:13)
Nov 08 09:40:35 nixserver0 immich[1229]:     at async g (/nix/store/nd9h4qd4a1v0fwp610xkb6baw56vrlry-immich-1.120.1/node_modules/exiftool-vendored/dist/AsyncRetry.js:8:20)
Nov 08 09:40:35 nixserver0 immich[1229]:     at async ServerInfoRepository.getBuildVersions (/nix/store/nd9h4qd4a1v0fwp610xkb6baw56vrlry-immich-1.120.1/dist/repositories/server-info.repository.js:78:23)
Nov 08 09:40:35 nixserver0 immich[1229]:     at async ServerService.getAboutInfo (/nix/store/nd9h4qd4a1v0fwp610xkb6baw56vrlry-immich-1.120.1/dist/services/server.service.js:36:31)
Nov 08 09:40:40 nixserver0 immich[1229]: [Nest] 1229  - 11/08/2024, 9:40:40 AM   ERROR [Api:ErrorInterceptor~bwday2jk] Unknown error: Error: Perl must be installed. Please add perl to your $PATH and try again.
Nov 08 09:40:40 nixserver0 immich[1229]: Error: Perl must be installed. Please add perl to your $PATH and try again.
Nov 08 09:40:40 nixserver0 immich[1229]:     at /nix/store/nd9h4qd4a1v0fwp610xkb6baw56vrlry-immich-1.120.1/node_modules/exiftool-vendored/dist/ExifTool.js:106:15
Nov 08 09:40:40 nixserver0 immich[1229]:     at async /nix/store/nd9h4qd4a1v0fwp610xkb6baw56vrlry-immich-1.120.1/node_modules/exiftool-vendored/dist/ExifTool.js:153:17
Nov 08 09:40:40 nixserver0 immich[1229]:     at async f (/nix/store/nd9h4qd4a1v0fwp610xkb6baw56vrlry-immich-1.120.1/node_modules/exiftool-vendored/dist/ExifTool.js:401:13)
Nov 08 09:40:40 nixserver0 immich[1229]:     at async g (/nix/store/nd9h4qd4a1v0fwp610xkb6baw56vrlry-immich-1.120.1/node_modules/exiftool-vendored/dist/AsyncRetry.js:8:20)
Nov 08 09:40:40 nixserver0 immich[1229]:     at async ServerInfoRepository.getBuildVersions (/nix/store/nd9h4qd4a1v0fwp610xkb6baw56vrlry-immich-1.120.1/dist/repositories/server-info.repository.js:78:23)
Nov 08 09:40:40 nixserver0 immich[1229]:     at async ServerService.getAboutInfo (/nix/store/nd9h4qd4a1v0fwp610xkb6baw56vrlry-immich-1.120.1/dist/services/server.service.js:36:31)
```


```git
diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
index 9562dc6301ed..81226591411c 100644
--- a/pkgs/by-name/im/immich/package.nix
+++ b/pkgs/by-name/im/immich/package.nix
@@ -24,6 +24,7 @@
   libraw,
   libheif,
   vips,
+  perl,
 }:
 let
   buildNpmPackage' = buildNpmPackage.override { inherit nodejs; };
@@ -209,6 +210,7 @@ buildNpmPackage' {
       --suffix PATH : "${
         lib.makeBinPath [
           exiftool
+          perl
           jellyfin-ffmpeg
         ]
       }"
```
