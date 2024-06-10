From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grafana-alloy: add NixOS module
Date: Mon, 10 Jun 2024 11:21:50 +0000
Message-ID: <318306.rc1633083262@nixpkgs.nixlore.dev>
In-Reply-To: <318306.rc1632923436@nixpkgs.nixlore.dev>
References: <318306@nixpkgs.nixlore.dev> <318306.rc1632923436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318306#discussion_r1633083262
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/grafana-alloy.nix b/nixos/modules/services/monitoring/grafana-alloy.nix
> @@ -0,0 +1,80 @@
> [...]
> +      serviceConfig = {
> +        Restart = "always";
> +        DynamicUser = true;
> +        RestartSec = 2;
> +        SupplementaryGroups = [
> +          # allow to read the systemd journal for loki log forwarding
> +          "systemd-journal"
> +        ];

Please see https://www.freedesktop.org/software/systemd/man/latest/systemd-journald.service.html#Access%20Control

We should __not__ grant the user `adm`. That's basically giving sudo rights.

> Journal files are, by default, owned and readable by the "systemd-journal" system group but are not writable. Adding a user to this group thus enables them to read the journal files.

It's just that in addition to the `systemd-journal` group it's recommended that `adm/wheel` get access to the logs through ACLs but that doesn't mean that every unit that accesses the journal should be `adm`! that would actually not be very secure.


Using the `systemd-journal` group sounds like the right thing to do here
