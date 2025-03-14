From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] systemd: make systemd-ssh-generator work
Date: Fri, 14 Mar 2025 16:07:28 +0000
Message-ID: <372979.rc1995847116@nixpkgs.nixlore.dev>
In-Reply-To: <372979.patch.0ea1aedc4d43@nixpkgs.nixlore.dev>
References: <372979@nixpkgs.nixlore.dev> <372979.patch.0ea1aedc4d43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372979#discussion_r1995847116
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -633,14 +576,80 @@ in
> [...]
> +          description = "SSH per-connection Daemon";
> +          after = [ "network.target" "sshd-keygen.service" ];
> +          wants = [ "sshd-keygen.service" ];
> +          stopIfChanged = false;
> +          path = [ cfg.package ];
> +          environment.LD_LIBRARY_PATH = nssModulesPath;
> +
> +          serviceConfig = {

The `Type=` of this service is implicitly "simple" https://www.freedesktop.org/software/systemd/man/latest/systemd.service.html#Type=

> If set to simple (the default if `ExecStart=` is specified but neither `Type=` nor `BusName=` are, and credentials are not used), the service manager will consider the unit started immediately after the main service process has been forked off (i.e. immediately after `fork()`, and before various process attributes have been configured and in particular before the new process has called `execve()` to invoke the actual service binary). Typically, `Type=exec` is the better choice, see below.
>
> It is expected that the process configured with `ExecStart=` is the main process of the service. In this mode, if the process offers functionality to other processes on the system, its communication channels should be installed before the service is started up (e.g. sockets set up by systemd, via socket activation), as the service manager will immediately proceed starting follow-up units, right after creating the main service process, and before executing the service's binary. Note that this means systemctl start command lines for simple services will report success _even if the service's binary cannot be invoked successfully_ (for example because the selected `User=` doesn't exist, or the service binary is missing).

On `Type=exec`:

> The `exec` type is similar to `simple`, but the service manager will consider the unit started immediately after the main service binary has been executed. The service manager will delay starting of follow-up units until that point. (Or in other words: simple proceeds with further jobs right after `fork()` returns, while exec will not proceed before both `fork()` and `execve()` in the service process succeeded.) Note that this means `systemctl start` command lines for exec services will report failure when the service's binary cannot be invoked successfully (for example because the selected `User=` doesn't exist, or the service binary is missing). 
>
> This type is implied if credentials are used (refer to `LoadCredential=` in [systemd.exec(5)](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#) for details).

I see below that the type for the other service is `notify`, which has this documentation:

> Behavior of `notify` is similar to `exec`; however, it is expected that the service sends a `"READY=1"` notification message via [sd_notify(3)](https://www.freedesktop.org/software/systemd/man/latest/sd_notify.html#) or an equivalent call when it has finished starting up. systemd will proceed with starting follow-up units after this notification message has been sent. If this option is used, `NotifyAccess=` (see below) should be set to open access to the notification socket provided by systemd. If `NotifyAccess=` is missing or set to none, it will be forcibly set to `main`.
>
> If the service supports reloading, and uses a signal to start the reload, using `notify-reload` instead is recommended.

Should this be Type=notify instead?
