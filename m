From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/binfmt: Add option to use static emulators when available
Date: Wed, 28 Aug 2024 12:04:40 +0000
Message-ID: <334859.rc1734555659@nixpkgs.nixlore.dev>
In-Reply-To: <334859.patch.b8c1ef98e466@nixpkgs.nixlore.dev>
References: <334859@nixpkgs.nixlore.dev> <334859.patch.b8c1ef98e466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334859#discussion_r1734555659
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/binfmt.nix b/nixos/modules/system/boot/binfmt.nix
> @@ -280,28 +278,50 @@ in {
> [...]
>        value = { config, ... }: let
> -        interpreter = getEmulator system;
> -        qemuArch = getQemuArch system;
> +        elaborated = lib.systems.elaborate { inherit system; };
> +        useStaticEmulator = cfg.preferStaticEmulators && elaborated.staticEmulatorAvailable pkgs;
> +        interpreter = elaborated.emulator (if useStaticEmulator then pkgs.pkgsStatic else pkgs);
> +
> +        qemuArch = elaborated.qemuArch;

```suggestion
        inherit (elaborated) qemuArch;
```
