From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Mon, 22 Jul 2024 19:23:06 +0000
Message-ID: <324911.rc1687041866@nixpkgs.nixlore.dev>
In-Reply-To: <324911.rc1686399271@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev> <324911.rc1686399271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#discussion_r1687041866
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -101,7 +102,10 @@ def write_loader_conf(profile: str | None, generation: int, specialisation: str
>      with open(f"{LOADER_CONF}.tmp", 'w') as f:
>          if TIMEOUT != "":
>              f.write(f"timeout {TIMEOUT}\n")
> -        f.write("default %s\n" % generation_conf_filename(profile, generation, specialisation))
> +        if XEN_EFI == "1":
> +            f.write("default xen.conf\n")
> +        else:
> +            f.write("default %s\n" % generation_conf_filename(profile, generation, specialisation))

Well, xen.efi does not support multiple instances of xen.cfg, which means generations are pretty difficult to implement. I sort of assumed rollbacks would work already, as systemd-boot would replace xen.cfg with an earlier file when you rollback, and xen.conf would then point to a xen.cfg that contains an earlier `init=` path.
