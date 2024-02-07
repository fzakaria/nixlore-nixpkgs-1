From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/appliance-repart-image: use UKI in docs
Date: Wed, 07 Feb 2024 16:40:02 +0000
Message-ID: <286717.rc1481777368@nixpkgs.nixlore.dev>
In-Reply-To: <286717.patch.66deaec720a5@nixpkgs.nixlore.dev>
References: <286717@nixpkgs.nixlore.dev> <286717.patch.66deaec720a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286717#discussion_r1481777368
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/building-images-via-systemd-repart.chapter.md b/nixos/doc/manual/installation/building-images-via-systemd-repart.chapter.md
> @@ -101,18 +102,8 @@ in
> [...]
> -
> -            "/EFI/nixos/kernel.efi".source =
> -              "${config.boot.kernelPackages.kernel}/${config.system.boot.loader.kernelFile}";
> -
> -            "/EFI/nixos/initrd.efi".source =
> -              "${config.system.build.initialRamdisk}/${config.system.boot.loader.initrdFile}";
> +            "/EFI/Linux/${config.system.boot.loader.ukiFile}".source =
> +              "${config.system.build.uki}/${config.system.boot.loader.ukiFile}";;

```suggestion
              "${config.system.build.uki}/${config.system.boot.loader.ukiFile}";
```
