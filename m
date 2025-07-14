From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxPackages.broadcom_sta: add fixes, patches for kernel 6.15, and security notices
Date: Mon, 14 Jul 2025 01:37:54 +0000
Message-ID: <421163.rc2203684740@nixpkgs.nixlore.dev>
In-Reply-To: <421163@nixpkgs.nixlore.dev>
References: <421163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421163#discussion_r2203684740
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -463,7 +463,12 @@ in
> [...]
>  
> -        broadcom_sta = callPackage ../os-specific/linux/broadcom-sta { };
> +        broadcom_sta = lib.warnOnInstantiate (
> +          "The Broadcom STA wireless driver is "
> +          + "not maintained and is incompatible with Linux kernel security mitigations. "
> +          + "It is heavily recommended to replace the hardware and remove the driver. "
> +          + "Proceed at your own risk!"
> +        ) (callPackage ../os-specific/linux/broadcom-sta { });

Let me know if there's a better way to implement this warning, (or if it should be changed to be under `meta.knownVulnerabilities`) this was what I found that would work.
