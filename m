From: "dsommers" <dsommers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvpn3: v20 -> v23
Date: Mon, 15 Jul 2024 09:27:38 +0000
Message-ID: <326623.rc1677545595@nixpkgs.nixlore.dev>
In-Reply-To: <326623.rc1676325712@nixpkgs.nixlore.dev>
References: <326623@nixpkgs.nixlore.dev> <326623.rc1676325712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326623#discussion_r1677545595
X-GitHub-Login: dsommers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/openvpn3.nix b/nixos/modules/programs/openvpn3.nix
> @@ -1,43 +1,42 @@
> [...]
> -      cfg.package
> -    ];
> -  };
> +    environment.systemPackages = [ cfg.package ];
> +
> +    systemd.packages = [ cfg.package ];
>  
> +    system.activationScripts.openvpn3-admin-init-config = ''

In regards to moving it to `ExecStartPre` .... OpenVPN 3 Linux does not ship any systemd unit files for the main services.  The `openvpn3-admin` is a stand-alone binary used for management purposes only.  In some cases it doesn't even depend on the OpenVPN 3 Linux services running (like the `openvpn3-admin journal` command).

The only unit file which is provided is `openvpn3-session@.service`.  That unit is just a wrapper around the `openvpn3-systemd` script to start VPN sessions via systemd (typically during boot).  This unit and the `openvpn3-systemd` script should not have any ties to the OpenVPN 3 Linux services other than being a consumer of the services provided by that stack.  It should definitely not configure the OpenVPN 3 Linux services.

Calling `openvpn3-admin init-config` frequently, outside of package install/updates, is not the intended purpose and I cannot guarantee unexpected behaviours by doing that.  Like the `openvpn3-service-netcfg` and `openvpn3-service-log` processes needing a hard restart to pick up changes.  And doing an `openvpn3-admin log-service` operation will change the run-time behaviour *and* save the current run-config to disk in some cases - thus overwriting an `openvpn3-admin init-config` run in between.  Also some changes to the `openvpn3-service-log` service will require a hard-restart of the service to pick up config changes (like switching between file, syslog and journald logging)
