From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/radicle: init services
Date: Thu, 27 Jun 2024 11:22:39 +0000
Message-ID: <314440.rc1656960361@nixpkgs.nixlore.dev>
In-Reply-To: <314440.patch.88fb6d37e393@nixpkgs.nixlore.dev>
References: <314440@nixpkgs.nixlore.dev> <314440.patch.88fb6d37e393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314440#discussion_r1656960361
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/radicle.nix b/nixos/modules/services/misc/radicle.nix
> @@ -0,0 +1,344 @@
> [...]
> +          "${cfg.configFile}:${env.RAD_HOME}/config.json"
> +          "${if isPath cfg.publicKeyFile then cfg.publicKeyFile else pkgs.writeText "radicle.pub" cfg.publicKeyFile}:${env.RAD_HOME}/keys/radicle.pub"
> +        ];
> +        KillMode = "process";
> +        StateDirectory = [ "radicle" ];
> +        DynamicUser = true;
> +        # The "radicale" user will be allocated when the first of the "radicle-*" services starts,
> +        # it will be shared among them, and be released when the last one of them exits.

Especially when multiple services share the same user, using DynamicUser can cause some strange behaviors.
