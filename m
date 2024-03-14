From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ivsc-firmware: add a1_prod symbolic links to fix ipu6 webcams
Date: Thu, 14 Mar 2024 16:31:40 +0000
Message-ID: <295508.rc1525177283@nixpkgs.nixlore.dev>
In-Reply-To: <295508.patch.4d2cc56b948b@nixpkgs.nixlore.dev>
References: <295508@nixpkgs.nixlore.dev> <295508.patch.4d2cc56b948b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295508#discussion_r1525177283
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/ivsc-firmware/default.nix b/pkgs/os-specific/linux/firmware/ivsc-firmware/default.nix
> @@ -23,6 +23,11 @@ stdenv.mkDerivation {
>      cp --no-preserve=mode --recursive ./firmware/* $out/lib/firmware/vsc/
>      install -D ./LICENSE $out/share/doc
>  
> +    mkdir -p $out/lib/firmware/vsc/soc_a1_prod
> +    for file in $out/lib/firmware/vsc/*.bin; do

```suggestion
    # According to Intel's documentation for prod platform the a1_prod postfix is need it (https://github.com/intel/ivsc-firmware)
    # This fixes ipu6 webcams
    for file in $out/lib/firmware/vsc/*.bin; do
```
