From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xow_dongle-firmware: install and use extra firmware blob, linuxPackages.xone: 0.3-unstable-2024-12-23 -> 0.3.1
Date: Tue, 27 May 2025 19:21:13 +0000
Message-ID: <400938.rc2110010766@nixpkgs.nixlore.dev>
In-Reply-To: <400938.patch.2d255fd8316a@nixpkgs.nixlore.dev>
References: <400938@nixpkgs.nixlore.dev> <400938.patch.2d255fd8316a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400938#discussion_r2110010766
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xo/xow_dongle-firmware/package.nix b/pkgs/by-name/xo/xow_dongle-firmware/package.nix
> @@ -4,36 +4,49 @@
>    fetchurl,
>    cabextract,
>  }:
> +let
> +  xow_dongle = fetchurl {
> +    name = "xow_dongle.cab";
> +    url = "http://download.windowsupdate.com/c/msdownload/update/driver/drvs/2017/07/1cd6a87c-623f-4407-a52d-c31be49e925c_e19f60808bdcbfbd3c3df6be3e71ffc52e43261e.cab";
> +    sha256 = "sha256-ZXNqhP9ANmRbj47GAr7ZGrY1MBnJyzIz3sq5/uwPbwQ=";

```suggestion
    hash = "sha256-ZXNqhP9ANmRbj47GAr7ZGrY1MBnJyzIz3sq5/uwPbwQ=";
```
