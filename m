From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] systemd: make systemd-ssh-generator work
Date: Fri, 14 Mar 2025 16:10:12 +0000
Message-ID: <372979.rc1995851729@nixpkgs.nixlore.dev>
In-Reply-To: <372979.patch.0ea1aedc4d43@nixpkgs.nixlore.dev>
References: <372979@nixpkgs.nixlore.dev> <372979.patch.0ea1aedc4d43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372979#discussion_r1995851729
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -633,14 +576,80 @@ in
> [...]
> +          path = [ cfg.package ];
> +          environment.LD_LIBRARY_PATH = nssModulesPath;
> +
> +          restartTriggers = [ config.environment.etc."ssh/sshd_config".source ];
> +
> +          serviceConfig = {
> +            Type = "notify";
> +            Restart = "always";

https://www.freedesktop.org/software/systemd/man/latest/systemd.service.html#Restart=

> Configures whether the service shall be restarted when the service process exits, is killed, or a timeout is reached. The service process may be the main service process, but it may also be one of the processes specified with `ExecStartPre=`, `ExecStartPost=`, `ExecStop=`, `ExecStopPost=`, or `ExecReload=`. When the death of the process is a result of systemd operation (e.g. service stop or restart), the service will not be restarted. Timeouts include missing the watchdog "keep-alive ping" deadline and a service start, reload, and stop operation timeouts.
>
> Takes one of `no`, `on-success`, `on-failure`, `on-abnormal`, `on-watchdog`, `on-abort`, or `always`. If set to `no` (the default), the service will not be restarted. If set to `on-success`, it will be restarted only when the service process exits cleanly.

It's not immediately clear to me why the service is set to restart always.
