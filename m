From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/homepage-dashboard: support structured config
Date: Mon, 04 Mar 2024 21:46:07 +0000
Message-ID: <291554.rc1511839093@nixpkgs.nixlore.dev>
In-Reply-To: <291554.patch.c0330351a06f@nixpkgs.nixlore.dev>
References: <291554@nixpkgs.nixlore.dev> <291554.patch.c0330351a06f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291554#discussion_r1511839093
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/homepage-dashboard.nix b/nixos/modules/services/misc/homepage-dashboard.nix
> @@ -25,31 +27,217 @@ in
> [...]
> +        description = "Homepage Dashboard";
> +        after = [ "network.target" ];
> +        wantedBy = [ "multi-user.target" ];
> +
> +        environment = {
> +          HOMEPAGE_CONFIG_DIR = configDir;
> +          PORT = toString cfg.listenPort;
> +          LOG_TARGETS = lib.mkIf managedConfig "stdout";

Control through this env var is introduced through the patch to the package.
