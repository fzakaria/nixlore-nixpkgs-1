From: "norpol" <norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Netdata make package upstream aligned
Date: Sun, 03 Aug 2025 15:44:00 +0000
Message-ID: <424414.rc2250025515@nixpkgs.nixlore.dev>
In-Reply-To: <424414.patch.3a5544302eac@nixpkgs.nixlore.dev>
References: <424414@nixpkgs.nixlore.dev> <424414.patch.3a5544302eac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424414#discussion_r2250025515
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

main controversial part, this would be the only service in nixpkgs using `LogNamespace`, I assume netdata uses this to avoid itself logging into the namespace they're uploading? I'm not sure.
