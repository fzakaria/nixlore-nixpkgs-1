From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bootspec: do not render initrd secrets needlessly
Date: Thu, 04 Jan 2024 21:01:06 +0000
Message-ID: <278609.rc1442248808@nixpkgs.nixlore.dev>
In-Reply-To: <278609.patch.b3d998e7eae4@nixpkgs.nixlore.dev>
References: <278609@nixpkgs.nixlore.dev> <278609.patch.b3d998e7eae4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278609#discussion_r1442248808
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -131,7 +131,8 @@ def write_entry(profile: str | None, generation: int, specialisation: str | None
>          specialisation=" (%s)" % specialisation if specialisation else "")
>  
>      try:
> -        subprocess.check_call([bootspec.initrdSecrets, "@efiSysMountPoint@%s" % (initrd)])
> +        if bootspec.initrdSecrets is not None:
> +            subprocess.check_call([bootspec.initrdSecrets, "@efiSysMountPoint@%s" % (initrd)])
>      except FileNotFoundError:
>          pass

Since this shouldn't happen unless there is an actual initrd secrets thing to call, we should remove this ignored exception so we don't squash actual issues with the system config (if they have initrd secrets, the initrd secrets tool should exist).
