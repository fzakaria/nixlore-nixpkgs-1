From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pkgsCross.mingwW64.libimobiledevice: fix build
Date: Sun, 14 Jul 2024 14:27:21 +0000
Message-ID: <326880.rc1677146278@nixpkgs.nixlore.dev>
In-Reply-To: <326880.rc1676905362@nixpkgs.nixlore.dev>
References: <326880@nixpkgs.nixlore.dev> <326880.rc1676905362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326880#discussion_r1677146278
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgcrypt/default.nix b/pkgs/development/libraries/libgcrypt/default.nix
> @@ -47,7 +47,7 @@ stdenv.mkDerivation rec {
>    # aarch64
>    configurePlatforms = [ "host" "build" ];
>  
> -  postConfigure = ''
> +  postConfigure = lib.optionalString (!stdenv.hostPlatform.isMinGW) ''

> I'm pretty sure you can pass the LDFLAGS in the configure flags

I tried that below, though I don't believe it has an effect, since even invalid flags don't throw an error?

> You should also be checking the target platform instead of the host because of how cross compiling works.

I believe the check is correct.

```
nix-repl> pkgsCross.mingwW64.stdenv.buildPlatform.system
"x86_64-linux"

nix-repl> pkgsCross.mingwW64.stdenv.hostPlatform.system  
"x86_64-windows"

nix-repl> pkgsCross.mingwW64.stdenv.targetPlatform.system
"x86_64-windows"
```
