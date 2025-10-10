From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/beszel: init
Date: Fri, 10 Oct 2025 11:32:06 +0000
Message-ID: <380731.rc2419596963@nixpkgs.nixlore.dev>
In-Reply-To: <380731.rc2418241972@nixpkgs.nixlore.dev>
References: <380731@nixpkgs.nixlore.dev> <380731.rc2418241972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380731#discussion_r2419596963
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/beszel-agent.nix b/nixos/modules/services/monitoring/beszel-agent.nix
> @@ -0,0 +1,114 @@
> [...]
> +        # adds ability to monitor docker/podman containers
> +        SupplementaryGroups =
> +          lib.optionals config.virtualisation.docker.enable [ "docker" ]
> +          ++ lib.optionals (
> +            config.virtualisation.podman.enable && config.virtualisation.podman.dockerSocket.enable
> +          ) [ "podman" ];
> +
> +        DynamicUser = true;

Is there a conflict if both DynamicUser and User is set?
