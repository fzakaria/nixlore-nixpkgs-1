From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init compressDrv and compressDrvWeb
Date: Sat, 03 Aug 2024 13:45:25 +0000
Message-ID: <292324.rc1702775463@nixpkgs.nixlore.dev>
In-Reply-To: <292324.patch.bbd0655ae828@nixpkgs.nixlore.dev>
References: <292324@nixpkgs.nixlore.dev> <292324.patch.bbd0655ae828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292324#discussion_r1702775463
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/compress-drv/default.nix b/pkgs/build-support/compress-drv/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +   use examples.
> +*/
> +{
> +  lib,
> +  xorg,
> +  runCommand,
> +}:
> +drv:

The placement is a little off,  

```suggestion
{
  lib,
  xorg,
  runCommand,
}
/** 
Placement for your documentation
*/
drv:
```

You can find the correct placement, by typing this into your repl.
Nix will print the source position of the lambda, you want to document

```nix repl
nix-repl> pkgs.compressDrv.__functor 1 
«lambda @ nixpkgs/pkgs/build-support/compress-drv/default.nix:38:1»
```
