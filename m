From: "arachnist" <arachnist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klipper-firmware: use gcc-arm-embedded-11
Date: Sun, 29 Oct 2023 14:14:40 +0000
Message-ID: <263813.rc1375445591@nixpkgs.nixlore.dev>
In-Reply-To: <263813@nixpkgs.nixlore.dev>
References: <263813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263813#discussion_r1375445591
X-GitHub-Login: arachnist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/klipper/klipper-firmware.nix b/pkgs/servers/klipper/klipper-firmware.nix
> @@ -7,7 +7,7 @@
>  , libusb1
>  , wxGTK32
>  , python3
> -, gcc-arm-embedded
> +, gcc-arm-embedded-11

Wouldn't it be better to override this in `all-packages.nix` like this?

```diff
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eacb266e2ff7..f039b169a82c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5783,7 +5783,7 @@ with pkgs;
 
   klipper = callPackage ../servers/klipper { };
 
-  klipper-firmware = callPackage ../servers/klipper/klipper-firmware.nix { };
+  klipper-firmware = callPackage ../servers/klipper/klipper-firmware.nix { gcc-arm-embedded = gcc-arm-embedded-11; };
 
   klipper-flash = callPackage ../servers/klipper/klipper-flash.nix { };
```
