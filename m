From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/tests: drop LegacyStartCommand
Date: Mon, 26 Feb 2024 11:16:56 +0000
Message-ID: <291544.rc1502442333@nixpkgs.nixlore.dev>
In-Reply-To: <291544.rc1502418915@nixpkgs.nixlore.dev>
References: <291544@nixpkgs.nixlore.dev> <291544.rc1502418915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291544#discussion_r1502442333
X-GitHub-Login: K900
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

You were probably using `-bios OVMF.fd`, which is not entirely correct, you actually need to use the `OVMF_CODE.fd` and `OVMF_VARS.fd` files separately. AFAICT Xen should do the right thing here, though I haven't tested it directly.
