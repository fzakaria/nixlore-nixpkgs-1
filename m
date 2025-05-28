From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xow_dongle-firmware: install and use extra firmware blob, linuxPackages.xone: 0.3-unstable-2024-12-23 -> 0.3.1
Date: Wed, 28 May 2025 19:51:18 +0000
Message-ID: <400938.rc2112639244@nixpkgs.nixlore.dev>
In-Reply-To: <400938.rc2112562264@nixpkgs.nixlore.dev>
References: <400938@nixpkgs.nixlore.dev> <400938.rc2112562264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400938#discussion_r2112639244
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xo/xow_dongle-firmware/package.nix b/pkgs/by-name/xo/xow_dongle-firmware/package.nix
> @@ -4,36 +4,48 @@
> [...]
> -  version = "2017-07";
> +  version = "0-unstable-2025-04-22";
>  
> -  dontConfigure = true;
> -  dontBuild = true;
> -
> -  src = fetchurl {
> +  xow_dongle = fetchurl {

I initially did try `srcs` but couldn't wrap my head around how it worked, there doesn't seem to be much documentation about how to actually access each of the srcs within the list. I tried something like this thinking it would work but it did not:

```nix
{
  stdenvNoCC,
  lib,
  fetchurl,
  cabextract,
}:
stdenvNoCC.mkDerivation rec {
  pname = "xow_dongle-firmware";
  version = "0-unstable-2025-04-22";

  srcs = [
    fetchurl
    {
      name = "xow_dongle.cab";
      url = "http://download.windowsupdate.com/c/msdownload/update/driver/drvs/2017/07/1cd6a87c-623f-4407-a52d-c31be49e925c_e19f60808bdcbfbd3c3df6be3e71ffc52e43261e.cab";
      hash = "sha256-ZXNqhP9ANmRbj47GAr7ZGrY1MBnJyzIz3sq5/uwPbwQ=";
    }
    fetchurl
    {
      name = "xow_dongle_045e_02e6.cab";
      url = "https://catalog.s.download.windowsupdate.com/d/msdownload/update/driver/drvs/2015/12/20810869_8ce2975a7fbaa06bcfb0d8762a6275a1cf7c1dd3.cab";
      hash = "sha256-5jiKJ6dXVpIN5zryRo461V16/vWavDoLUICU4JHRnwg=";
    }
  ];

  sourceRoot = ".";

  dontConfigure = true;
  dontBuild = true;

  nativeBuildInputs = [cabextract];

  unpackPhase = ''
    cabextract -F FW_ACC_00U.bin ./xow_dongle.cab
    mv FW_ACC_00U.bin xow_dongle.bin

    cabextract -F FW_ACC_00U.bin ./xow_dongle_045e_02e6.cab
    mv FW_ACC_00U.bin xow_dongle_045e_02e6.bin
  '';

  installPhase = ''
    install -Dm644 xow_dongle.bin $out/lib/firmware/xow_dongle.bin
    install -Dm644 xow_dongle_045e_02e6.bin $out/lib/firmware/xow_dongle_045e_02e6.bin
  '';

  meta = with lib; {
    description = "Xbox One wireless dongle firmware";
    homepage = "https://www.xbox.com/en-NZ/accessories/adapters/wireless-adapter-windows";
    license = licenses.unfree;
    maintainers = with maintainers; [
      rhysmdnz
      fazzi
    ];
    platforms = platforms.linux;
  };
}
```
