From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/beszel: init
Date: Fri, 10 Oct 2025 00:31:10 +0000
Message-ID: <380731.rc2418241972@nixpkgs.nixlore.dev>
In-Reply-To: <380731.patch.f5d45f349977@nixpkgs.nixlore.dev>
References: <380731@nixpkgs.nixlore.dev> <380731.patch.f5d45f349977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380731#discussion_r2418241972
X-GitHub-Login: h7x4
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

```suggestion
        DynamicUser = true;
        User = "beszel-agent";
```
