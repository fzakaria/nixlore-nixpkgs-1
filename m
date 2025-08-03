From: "norpol" <norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Netdata make package upstream aligned
Date: Sun, 03 Aug 2025 16:01:12 +0000
Message-ID: <424414.rc2250030890@nixpkgs.nixlore.dev>
In-Reply-To: <424414.rc2250025515@nixpkgs.nixlore.dev>
References: <424414@nixpkgs.nixlore.dev> <424414.rc2250025515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424414#discussion_r2250030890
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
> @@ -334,20 +336,27 @@ in
> [...]
> +          NETDATA_CLAIM_TOKEN="$(cat "$CREDENTIALS_DIRECTORY/token")"
> +          echo "Loaded NETDATA_CLAIM_TOKEN into env"
> +        '')
> +        "exec netdata -D"
> +      ];
>        serviceConfig = {
> -        ExecStart = "${cfg.package}/bin/netdata -P /run/netdata/netdata.pid -D -c /etc/netdata/netdata.conf";
> +        LogNamespace = "netdata";

When using `withSystemdJournal` usage of `LogNamespace` can be encouraged: https://learn.netdata.cloud/docs/logs/systemd-journal-logs/systemd-journal-plugin-reference

Without that there is no benefit in enabling this option.
