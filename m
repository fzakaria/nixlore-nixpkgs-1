From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/victoriametrics: harden systemd unit, add more options.
Date: Thu, 31 Oct 2024 15:34:16 +0000
Message-ID: <350737.rc1824686653@nixpkgs.nixlore.dev>
In-Reply-To: <350737.rc1823180270@nixpkgs.nixlore.dev>
References: <350737@nixpkgs.nixlore.dev> <350737.rc1823180270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350737#discussion_r1824686653
X-GitHub-Login: ryan4yin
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

I have no preference on this option either; I have revert this change & remove these two lines to avoid breaking changes.
