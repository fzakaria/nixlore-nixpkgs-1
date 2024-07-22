From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Mon, 22 Jul 2024 20:16:59 +0000
Message-ID: <324911.rc1687093875@nixpkgs.nixlore.dev>
In-Reply-To: <324911.rc1686399271@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev> <324911.rc1686399271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#discussion_r1687093875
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

Actually, according to the new documentation, it may be possible to pass the -cfg command line option to xen.efi, and there is some special configuration handling based on the filename of the .efi file. I didn't see this documentation before, as I was looking at the wiki, and it said these features don't exist.

The requirement to remain on the same directory as the kernel, initrd and xen.cfg remain, but it may be possible to skip the extraEntries stuff and generalise this into a bootspec-compatible generator, just like the kernel system.
