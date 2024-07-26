From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: init boot counting
Date: Fri, 26 Jul 2024 09:07:53 +0000
Message-ID: <330017.rc1692747947@nixpkgs.nixlore.dev>
In-Reply-To: <330017.patch.64edc7f00fea@nixpkgs.nixlore.dev>
References: <330017@nixpkgs.nixlore.dev> <330017.patch.64edc7f00fea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330017#discussion_r1692747947
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/boot-counting.md b/nixos/modules/system/boot/loader/systemd-boot/boot-counting.md
> @@ -0,0 +1,37 @@
> [...]
> +For example, if you are running `nsd`, an authoritative DNS server on a machine and you want to be sure that a *good* entry is an entry where that DNS server is started successfully. A configuration for that NixOS machine could look like that:
> +
> +```
> +boot.loader.systemd-boot.bootCounting.enable = true;
> +services.nsd.enable = true;
> +/* rest of nsd configuration omitted */
> +
> +systemd.services.nsd = {

This doesn't do what you want at all!  If Nsd is of Type=simple so you cant detect failures to start in the initial transaction. Boot-complete will be reached even if nsd fails to start and this config will end up in an infinite reboot loop
