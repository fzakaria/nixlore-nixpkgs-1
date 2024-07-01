From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init compressDrv and compressDrvWeb
Date: Mon, 01 Jul 2024 16:58:34 +0000
Message-ID: <292324.rc1661322487@nixpkgs.nixlore.dev>
In-Reply-To: <292324.r2151831550@nixpkgs.nixlore.dev>
References: <292324@nixpkgs.nixlore.dev> <292324.r2151831550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292324#discussion_r1661322487
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/compress-drv/compress-drv-test.nix b/pkgs/build-support/compress-drv/compress-drv-test.nix
> @@ -0,0 +1,29 @@
> +{
> +  gzip,
> +  callPackage,
> +  runCommand,
> +}: let
> +  compressDrv = (callPackage ./compress-drv.nix {}).compressDrv;

We can accept `compressDrv` and have `callPackage` call it for us.
```suggestion
  compressDrv,
}:

let
```
