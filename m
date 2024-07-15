From: "dsommers" <dsommers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvpn3: v20 -> v23
Date: Mon, 15 Jul 2024 10:00:18 +0000
Message-ID: <326623.rc1677586048@nixpkgs.nixlore.dev>
In-Reply-To: <326623.rc1676325712@nixpkgs.nixlore.dev>
References: <326623@nixpkgs.nixlore.dev> <326623.rc1676325712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326623#discussion_r1677586048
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

That will only work if the VPN sessions are started using the `openvpn3-sessions@.service` unit.  There are no guarantee VPN sessions will only be started via this systemd unit.

VPN sessions can be started using the `openvpn3 session-start` command, or via third-party tools like [openvpn3-indicator](https://github.com/OpenVPN/openvpn3-indicator/), not being managed by systemd at all.  In our roadmap we also have NetworkManager integration too.  And there is also a [Cockpit integration](https://codeberg.org/OpenVPN/cockpit-openvpn-connector/) for Cloud Connexa, which can also start/stop sessions related to Cloud Connexa.

The `openvpn3` command, openvpn3-indicator, `openvpn3-systemd`,the Cockpit integration and a future NetworkManager integration - what they have in common is that they are purely D-Bus clients interacting with D-Bus services.  They don't establish the VPN tunnels themselves, they ask the service stack to do that for them.  Which is why VPN sessions and configuration profiles can be managed across multiple "user front-ends".

A VPN service may be started using he Cockpit interface, restarted by `openvpn3 session-manage` and stopped using openvpn3-indicator, all without causing chaos for each other.

That's why package install/update is the best place to do this call; not at runtime with a VPN session start.
