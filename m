From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/victoriametrics: harden systemd unit, add more options.
Date: Wed, 30 Oct 2024 18:25:36 +0000
Message-ID: <350737.rc1823180270@nixpkgs.nixlore.dev>
In-Reply-To: <350737.patch.89b4cb7299c6@nixpkgs.nixlore.dev>
References: <350737@nixpkgs.nixlore.dev> <350737.patch.89b4cb7299c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350737#discussion_r1823180270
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

we are missing that port option now if i see it correctly.

I assume something like https://github.com/Shawn8901/nixpkgs/commit/9d62a026738222652cb5a3c7c820b62ec167b9b6 are the needed changes for the port missing.

Tho i receive an error on serviceConfig Building  (~still investigating~ that might fix overall eval https://github.com/NixOS/nixpkgs/commit/3c42e6f2b12ad25122c449b29e7db149d3a8832a)
