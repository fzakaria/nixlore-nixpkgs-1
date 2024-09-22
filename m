From: "claes" <claes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak: Don't propagate $TZDIR into sandbox
Date: Sun, 22 Sep 2024 14:56:13 +0000
Message-ID: <343704.rc1770572863@nixpkgs.nixlore.dev>
In-Reply-To: <343704.rc1770557366@nixpkgs.nixlore.dev>
References: <343704@nixpkgs.nixlore.dev> <343704.rc1770557366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343704#discussion_r1770572863
X-GitHub-Login: claes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flatpak/package.nix b/pkgs/by-name/fl/flatpak/package.nix
> @@ -122,21 +121,6 @@ stdenv.mkDerivation (finalAttrs: {
>      # https://github.com/NixOS/nixpkgs/issues/119433
>      ./fix-fonts-icons.patch
>  
> -    # TODO: Remove when updating to 1.16

I think I understand now what Flatpaks attempt to do. But I don't think it works.

For example, when I set TZDIR to some custom directory where I add a test file, it is not present in the sandbox when running current nixpkgs 


```
sh-5.2$ mkdir /tmp/zoneinfo #NixOS host
sh-5.2$ cp -ar /etc/zoneinfo/* /tmp/zoneinfo
sh-5.2$ touch /tmp/zoneinfo/test #Create customer zoneinfo dir with test file
sh-5.2$ ./result/bin/flatpak  --env=TZDIR=/tmp/zoneinfo run tv.kodi.Kodi & 
[1] 63207
sh-5.2$ libva info: VA-API version 1.19.0
libva info: Trying to open /usr/lib/x86_64-linux-gnu/dri/iHD_drv_video.so
libva info: Trying to open /usr/lib/x86_64-linux-gnu/dri/intel-vaapi-driver/iHD_drv_video.so
libva info: Found init function __vaDriverInit_1_19
libva info: va_openDriver() returns 0
./result 
sh-5.2$ ./result/bin/flatpak enter $(pidof /app/lib/kodi/kodi.bin) bash
bash-5.2$ ls -l /usr/share/zoneinfo/test
ls: cannot access '/usr/share/zoneinfo/test': No such file or directory
```
