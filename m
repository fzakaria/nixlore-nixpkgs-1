From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: init boot counting
Date: Sat, 09 Dec 2023 22:53:34 +0000
Message-ID: <273062.rc1421605579@nixpkgs.nixlore.dev>
In-Reply-To: <273062.patch.eb435897a6de@nixpkgs.nixlore.dev>
References: <273062@nixpkgs.nixlore.dev> <273062.patch.eb435897a6de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273062#discussion_r1421605579
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -61,31 +130,31 @@ def system_dir(profile: str | None, generation: int, specialisation: str | None)
> [...]
>          if not @editor@:
>              f.write("editor 0\n")
>          f.write("console-mode @consoleMode@\n")
>          f.flush()
>          os.fsync(f.fileno())
>      os.rename("@efiSysMountPoint@/loader/loader.conf.tmp", "@efiSysMountPoint@/loader/loader.conf")
>  
> +def scan_entries() -> Generator[Entry, None, None]:

```suggestion
def scan_entries() -> Generator[Entry, None, None]:
"""
   Scan all entries in $ESP/loader/entries/*
   Does not support Type 2 entries as we do not support them at all in the code.
   Returns a generator of Entry.
"""
```
