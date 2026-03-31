From: "Stzx" <Stzx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/btrbk: fix sudo wheel group requirement
Date: Tue, 31 Mar 2026 11:22:51 +0000
Message-ID: <406038.rc3015246535@nixpkgs.nixlore.dev>
In-Reply-To: <406038.rc3010568971@nixpkgs.nixlore.dev>
References: <406038@nixpkgs.nixlore.dev> <406038.rc3010568971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406038#discussion_r3015246535
X-GitHub-Login: Stzx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/btrbk.nix b/nixos/modules/services/backup/btrbk.nix
> @@ -321,6 +327,7 @@ in
>        createHome = true;
>        shell = "${pkgs.bash}/bin/bash";
>        group = "btrbk";
> +      extraGroups = sudoWheel;

It looks like it will definitely leak permissions; 

the PR should be closed, or does someone have a better approach?

```
Matching Defaults entries for btrbk on machine:
    env_keep+=TERMINFO_DIRS, env_keep+=TERMINFO

User btrbk may run the following commands on machine:
    (ALL : ALL) SETENV: ALL
    (ALL : ALL) NOPASSWD: /nix/store/v5j0f33g40ridsqdvljgvwp9939aiimp-btrfs-progs-6.19.1/bin/btrfs, /nix/store/74sind1d6vf2bfwd7yklg8chsvzqxmmq-coreutils-9.10/bin/mkdir, /nix/store/74sind1d6vf2bfwd7yklg8chsvzqxmmq-coreutils-9.10/bin/readlink, /run/current-system/sw/bin/btrfs, /run/current-system/sw/bin/mkdir, /run/current-system/sw/bin/readlink
```
