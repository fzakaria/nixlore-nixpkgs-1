From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: init boot counting
Date: Sun, 07 Jan 2024 10:28:08 +0000
Message-ID: <273062.rc1443978070@nixpkgs.nixlore.dev>
In-Reply-To: <273062.patch.eb435897a6de@nixpkgs.nixlore.dev>
References: <273062@nixpkgs.nixlore.dev> <273062.patch.eb435897a6de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273062#discussion_r1443978070
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -28,7 +29,117 @@ class BootSpec:
> [...]
> +    description: str
> +    kernel: str
> +    initrd: str
> +    kernel_params: str
> +    machine_id: str
> +
> +    @classmethod
> +    def from_path(cls: Type[U], path: Path) -> U:

This should also work instead of TypeVar:

```suggestion
    def from_path(cls: Type[U], path: Path) -> "DiskEntry":
```
