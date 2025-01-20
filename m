From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: strip newline from machine-id
Date: Mon, 20 Jan 2025 12:31:01 +0000
Message-ID: <375298.rc1922332716@nixpkgs.nixlore.dev>
In-Reply-To: <375298.patch.3de7bccd4aea@nixpkgs.nixlore.dev>
References: <375298@nixpkgs.nixlore.dev> <375298.patch.3de7bccd4aea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375298#discussion_r1922332716
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -277,7 +277,7 @@ def get_profiles() -> list[str]:
>  def install_bootloader(args: argparse.Namespace) -> None:
>      try:
>          with open("/etc/machine-id") as machine_file:
> -            machine_id = machine_file.readlines()[0]
> +            machine_id = machine_file.readlines()[0].strip()

Looks about right. Systemd will add a newline by default when it writes this file
and we do this:

```
            f.write("machine-id %s\n" % machine_id)
```
