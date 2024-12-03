From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/grub: add new implementation of `install-grub.pl`
Date: Tue, 03 Dec 2024 01:31:18 +0000
Message-ID: <317026.rc1866854457@nixpkgs.nixlore.dev>
In-Reply-To: <317026.patch.8fd8f8f005ec@nixpkgs.nixlore.dev>
References: <317026@nixpkgs.nixlore.dev> <317026.patch.8fd8f8f005ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317026#discussion_r1866854457
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
> @@ -738,13 +746,23 @@ in
> [...]
> -      '') + cfg.extraInstallCommands);
> +          ng = pkgs.install-grub-ng.override {
> +            inherit (config.system.nixos) distroName;
> +          };
> +          genRun = args: if cfg.useInstallNg then
> +            "${lib.getExe ng} ${grubConfig args} $@\n"
> +          else
> +            "${lib.getExe perl} ${install-grub-pl} ${grubConfig args} $@\n";

Might as well fix the shell quoting issue:
```suggestion
            ''${lib.getExe ng} ${grubConfig args} "$@"\n''
          else
            ''${lib.getExe perl} ${install-grub-pl} ${grubConfig args} "$@"\n'';
```
