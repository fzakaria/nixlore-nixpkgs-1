From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: support dm-verity
Date: Tue, 03 Sep 2024 09:57:46 +0000
Message-ID: <336983.rc1741780135@nixpkgs.nixlore.dev>
In-Reply-To: <336983.patch.d0213a75e0ac@nixpkgs.nixlore.dev>
References: <336983@nixpkgs.nixlore.dev> <336983.patch.d0213a75e0ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336983#discussion_r1741780135
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -398,9 +401,9 @@ in {
>      ++ lib.optional (cfg.enableTpm2 && !(pkgs.stdenv.hostPlatform.isRiscV64 || pkgs.stdenv.hostPlatform.isArmv7)) "tpm-crb"
>      ++ lib.optional cfg.package.withEfi "efivarfs";
>  
> -    boot.kernelParams = [
> -      "root=${config.boot.initrd.systemd.root}"
> -    ] ++ lib.optional (config.boot.resumeDevice != "") "resume=${config.boot.resumeDevice}"
> +    boot.kernelParams = []
> +      ++ lib.optional (config.boot.initrd.systemd.root != "custom") "root=${config.boot.initrd.systemd.root}"

```suggestion
    boot.kernelParams =
      lib.optional (config.boot.initrd.systemd.root != "custom") "root=${config.boot.initrd.systemd.root}"
```
