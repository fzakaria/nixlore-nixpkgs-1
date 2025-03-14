From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] systemd: make systemd-ssh-generator work
Date: Fri, 14 Mar 2025 15:59:17 +0000
Message-ID: <372979.rc1995835123@nixpkgs.nixlore.dev>
In-Reply-To: <372979.patch.0ea1aedc4d43@nixpkgs.nixlore.dev>
References: <372979@nixpkgs.nixlore.dev> <372979.patch.0ea1aedc4d43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372979#discussion_r1995835123
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -633,14 +576,80 @@ in
> [...]
> +          serviceConfig = {
> +            ExecStart = lib.concatStringsSep " " [
> +              "-${lib.getExe' cfg.package "sshd"}"
> +              "-i"
> +              "-D"
> +              "-f /etc/ssh/sshd_config"
> +            ];
> +            KillMode = "process";

https://www.freedesktop.org/software/systemd/man/latest/systemd.kill.html#KillMode=

> If set to `control-group`, all remaining processes in the control group of this unit will be killed on unit stop (for services: after the stop command is executed, as configured with `ExecStop=`). If set to `mixed`, the `SIGTERM` signal (see below) is sent to the main process while the subsequent `SIGKILL` signal (see below) is sent to all remaining processes of the unit's control group. If set to `process`, only the main process itself is killed (not recommended!). If set to `none`, no process is killed (**strongly recommended against!**). In this case, only the stop command will be executed on unit stop, but no process will be killed otherwise. Processes remaining alive after stop are left in their control group and the control group continues to exist after stop unless empty.
