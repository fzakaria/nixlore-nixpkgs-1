From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: init boot counting
Date: Sun, 07 Jan 2024 10:26:19 +0000
Message-ID: <273062.rc1443977690@nixpkgs.nixlore.dev>
In-Reply-To: <273062.patch.eb435897a6de@nixpkgs.nixlore.dev>
References: <273062@nixpkgs.nixlore.dev> <273062.patch.eb435897a6de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273062#discussion_r1443977690
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -28,7 +29,117 @@ class BootSpec:
> [...]
> +                          initrd=self.initrd,
> +                          kernel_params=self.kernel_params,
> +                          machine_id=self.machine_id,
> +                          description=self.description,
> +                          sort_key="default" if self.default else "non-default"))
> +            f.flush()
> +            os.fsync(f.fileno())
> +        os.rename(tmp_path, self.path)

```suggestion
        tmp_path.rename(self.path)
```
