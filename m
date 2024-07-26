From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Fri, 26 Jul 2024 09:27:13 +0000
Message-ID: <324127.rc1692771661@nixpkgs.nixlore.dev>
In-Reply-To: <324127.rc1692704140@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev> <324127.rc1692704140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#discussion_r1692771661
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -0,0 +1,283 @@
> [...]
> +          IMMICH_MACHINE_LEARNING_URL = "http://localhost:3003";
> +        }
> +        cfg.environment
> +      ];
> +
> +      serviceConfig = commonServiceConfig // {
> +        ExecStart = lib.getExe cfg.package;
> +        EnvironmentFile = mkIf (cfg.secretsFile != null) cfg.secretsFile;

I don't think that would gain anything. Immich expects this to be an env var, so all we would do with the credentials file is put it in an env var ourselves.
IMO systemd creds only make sense if the application can read from a file directly
