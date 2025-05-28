From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xow_dongle-firmware: install and use extra firmware blob, linuxPackages.xone: 0.3-unstable-2024-12-23 -> 0.3.1
Date: Wed, 28 May 2025 12:17:25 +0000
Message-ID: <400938.rc2111703896@nixpkgs.nixlore.dev>
In-Reply-To: <400938.patch.2d255fd8316a@nixpkgs.nixlore.dev>
References: <400938@nixpkgs.nixlore.dev> <400938.patch.2d255fd8316a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400938#discussion_r2111703896
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xo/xow_dongle-firmware/package.nix b/pkgs/by-name/xo/xow_dongle-firmware/package.nix
> @@ -4,36 +4,48 @@
> [...]
> +    url = "https://catalog.s.download.windowsupdate.com/d/msdownload/update/driver/drvs/2015/12/20810869_8ce2975a7fbaa06bcfb0d8762a6275a1cf7c1dd3.cab";
> +    hash = "sha256-5jiKJ6dXVpIN5zryRo461V16/vWavDoLUICU4JHRnwg=";
> +  };
> +
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  buildInputs = [ cabextract ];

```suggestion
  nativeBuildInputs = [ cabextract ];
```
