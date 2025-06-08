From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vintagestory: init at 1.20.11
Date: Sun, 08 Jun 2025 17:11:19 +0000
Message-ID: <414845.rc2134773495@nixpkgs.nixlore.dev>
In-Reply-To: <414845.patch.e29d673ab226@nixpkgs.nixlore.dev>
References: <414845@nixpkgs.nixlore.dev> <414845.patch.e29d673ab226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414845#discussion_r2134773495
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/vintagestory.nix b/nixos/modules/services/games/vintagestory.nix
> @@ -0,0 +1,118 @@
> [...]
> +
> +      script = ''
> +        ${lib.getExe' cfg.package "vintagestory-server"} \
> +          ${lib.optionalString (cfg.host != null) "--ip ${cfg.host}"} \
> +          --port ${builtins.toString cfg.port} \
> +          --maxclients ${builtins.toString cfg.maxClients} \
> +          --dataPath /var/lib/${cfg.dataPath} \
> +          ${lib.concatStringsSep " " cfg.extraFlags}

Have you considered `lib.cli.toGNUCommandLine`?
