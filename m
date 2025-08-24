From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/filesystems: fix special file-systems for systemd-nspawn
Date: Sun, 24 Aug 2025 09:40:00 +0000
Message-ID: <345899.rc2296589761@nixpkgs.nixlore.dev>
In-Reply-To: <345899.rc1903353544@nixpkgs.nixlore.dev>
References: <345899@nixpkgs.nixlore.dev> <345899.rc1903353544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345899#discussion_r2296589761
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
> @@ -443,19 +443,19 @@ in
> [...]
>        # nodes).
>        "/sys" = { fsType = "sysfs"; options = [ "nosuid" "noexec" "nodev" ]; };
> +    } // optionalAttrs (!config.boot.isNspawnContainer) {
> +      "/proc" = { fsType = "proc"; options = [ "nosuid" "noexec" "nodev" ]; };
> +      "/run" = { fsType = "tmpfs"; options = [ "nosuid" "nodev" "strictatime" "mode=755" "size=${config.boot.runSize}" ]; };
> +      "/dev" = { fsType = "devtmpfs"; options = [ "nosuid" "strictatime" "mode=755" "size=${config.boot.devSize}" ]; };
> +      "/dev/shm" = { fsType = "tmpfs"; options = [ "nosuid" "nodev" "strictatime" "mode=1777" "size=${config.boot.devShmSize}" ]; };
> +      "/dev/pts" = { fsType = "devpts"; options = [ "nosuid" "noexec" "mode=620" "ptmxmode=0666" "gid=${toString config.ids.gids.tty}" ]; };

Honestly, I think the way you have it here already is fine. That was more of an idea than a goal :P

(we need to kill `specialFileSystems` at some point somehow anyway)
