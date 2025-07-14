From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxPackages.broadcom_sta: add fixes, patches for kernel 6.15, and security notices
Date: Mon, 14 Jul 2025 10:44:31 +0000
Message-ID: <421163.rc2204541934@nixpkgs.nixlore.dev>
In-Reply-To: <421163.rc2203684740@nixpkgs.nixlore.dev>
References: <421163@nixpkgs.nixlore.dev> <421163.rc2203684740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421163#discussion_r2204541934
X-GitHub-Login: alyssais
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

Putting this string in knownVulnerabilities would be much better because then there's a mechanism for users who've read the message to silence it.
