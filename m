From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/victoriametrics: harden systemd unit, add more options.
Date: Wed, 30 Oct 2024 19:12:21 +0000
Message-ID: <350737.rc1823239280@nixpkgs.nixlore.dev>
In-Reply-To: <350737.rc1823180270@nixpkgs.nixlore.dev>
References: <350737@nixpkgs.nixlore.dev> <350737.rc1823180270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350737#discussion_r1823239280
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/victoriametrics.nix b/nixos/modules/services/databases/victoriametrics.nix
> @@ -1,65 +1,193 @@
> [...]
> +        StateDirectoryMode = "0700";
> +
> +        # Increase the limit to avoid errors like 'too many open files'  when merging small parts
>          LimitNOFILE = 1048576;
> +
> +        # Hardening
> +        AmbientCapabilities = lib.mkIf (cfg.port < 1024) [ "CAP_NET_BIND_SERVICE" ];
> +        CapabilityBoundingSet = if (cfg.port < 1024) then [ "CAP_NET_BIND_SERVICE" ] else [ "" ];

in case we want to keep the port option change (i dont dislike it), we might want to add a changelog for that, it did at least break my setup as i was using the listenAddress to configure the grafana datasource provisioning, leading to a broken alerting afterwards.
