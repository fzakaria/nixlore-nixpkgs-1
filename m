From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init compressDrv and compressDrvWeb
Date: Mon, 01 Jul 2024 16:51:41 +0000
Message-ID: <292324.rc1661315520@nixpkgs.nixlore.dev>
In-Reply-To: <292324.patch.bbd0655ae828@nixpkgs.nixlore.dev>
References: <292324@nixpkgs.nixlore.dev> <292324.patch.bbd0655ae828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292324#discussion_r1661315520
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -40649,6 +40649,8 @@ with pkgs;
>      };
>    };
>  
> +  inherit (callPackage ../build-support/compress-drv/compress-drv.nix { }) compressDrv compressDrvWeb;

```suggestion
compressDrv = callPackage ../build-support/compress-drv { };
compressDrvWeb = callPackage ../build-support/compress-drv/web.nix { };
```
