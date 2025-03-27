From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xen multiboot kernel to bootspec and package, refactor boot options, add xen bootspec support to Limine
Date: Thu, 27 Mar 2025 15:47:13 +0000
Message-ID: <393287.rc2016985947@nixpkgs.nixlore.dev>
In-Reply-To: <393287.rc2016745024@nixpkgs.nixlore.dev>
References: <393287@nixpkgs.nixlore.dev> <393287.rc2016745024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393287#discussion_r2016985947
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
> @@ -122,18 +131,72 @@ class BootSpec:
> [...]
>      initrd: str | None = None
>      initrdSecrets: str | None = None
>  
> -
>  def bootjson_to_bootspec(bootjson: dict) -> BootSpec:
>      specialisations = bootjson['org.nixos.specialisation.v1']
>      specialisations = {k: bootjson_to_bootspec(v) for k, v in specialisations.items()}
> +    xen = bootjson['org.xenproject.bootspec.v1']

Which option creates the Xen bootspec btw? I've been unable to find it and `virtualisation.xen.enable` didn't work
