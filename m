From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/tests: drop LegacyStartCommand
Date: Mon, 26 Feb 2024 10:57:25 +0000
Message-ID: <291544.rc1502418915@nixpkgs.nixlore.dev>
In-Reply-To: <291544.patch.a15aa7a3f35e@nixpkgs.nixlore.dev>
References: <291544@nixpkgs.nixlore.dev> <291544.patch.a15aa7a3f35e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291544#discussion_r1502418915
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/4.15.nix b/pkgs/applications/virtualization/xen/4.15.nix
> @@ -125,7 +125,7 @@ callPackage (import ./generic.nix (rec {
>      ++ optional (withSeabios) "--with-system-seabios=${seabios}/share/seabios"
>      ++ optional (!withInternalSeabios && !withSeabios) "--disable-seabios"
>  
> -    ++ optional (withOVMF) "--with-system-ovmf=${OVMF.fd}/FV/OVMF.fd"
> +    ++ optional (withOVMF) "--with-system-ovmf=${OVMF.firmware}"

This is a different file.
```
nix-repl> OVMF.firmware
"/nix/store/jhnng8aqgw824a08ly9h878rzzgm5m92-OVMF-202402-fd/FV/OVMF_CODE.fd"
```

The other day I tried to boot a USB stick in `qemu`, but it didn't work with this attribute; I had to use `OVMF.fd`, not `OVMF_CODE.fd`.

Maybe this use case is different; I'm certainly no expert on this, but it looks wrong.
