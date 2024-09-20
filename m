From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] steam: decimate
Date: Fri, 20 Sep 2024 04:35:27 +0000
Message-ID: <341219.c2362799696@nixpkgs.nixlore.dev>
In-Reply-To: <341219@nixpkgs.nixlore.dev>
References: <341219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341219#issuecomment-2362799696
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This helped, got a different error and a dump

```
diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
index b40314b7f252..aa405efa401d 100644
--- a/pkgs/games/steam/fhsenv.nix
+++ b/pkgs/games/steam/fhsenv.nix
@@ -46,6 +46,7 @@ let

     # https://gitlab.steamos.cloud/steamrt/steam-runtime-tools/-/blob/main/docs/distro-assumptions.md#shared-libraries
     multiPkgs = pkgs: with pkgs; [
+      glib # complains about steamui.so undefined symbols
       glibc
       libxcrypt
       libGL
```

```
src/vgui2/src/surface_linux.cpp (1954) : glXChooseVisual failed
src/vgui2/src/surface_linux.cpp (1954) : glXChooseVisual failed
src/vgui2/src/surface_linux.cpp (1954) : Fatal assert; application exiting
src/vgui2/src/surface_linux.cpp (1954) : Fatal assert; application exiting
09/19 22:33:37 Init: Installing breakpad exception handler for appid(steam)/version(1726604483)/tid(301391)
assert_20240919223337_8.dmp[301468]: Uploading dump (out-of-process)
/tmp/dumps/assert_20240919223337_8.dmp
```
