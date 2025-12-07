From: "qvalentin" <qvalentin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] spliit: init at 1.19.1
Date: Sun, 07 Dec 2025 19:51:59 +0000
Message-ID: <394621.rc2596556032@nixpkgs.nixlore.dev>
In-Reply-To: <394621.rc2596479988@nixpkgs.nixlore.dev>
References: <394621@nixpkgs.nixlore.dev> <394621.rc2596479988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394621#discussion_r2596556032
X-GitHub-Login: qvalentin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/spliit.nix b/nixos/modules/services/web-apps/spliit.nix
> @@ -0,0 +1,245 @@
> [...]
> +            )
> +          else
> +            lib.getExe cfg.package;
> +        Restart = "always";
> +        User = cfg.user;
> +        Group = cfg.group;
> +        LoadCredential =
> +          lib.optional (cfg.secretFile != null) "env-secrets:${cfg.secretFile}"

`env-secrets` can be any identifier.

https://systemd.io/CREDENTIALS/

But lets try to omit it.
