From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/forgejo: refactor secrets, add `cfg.secrets`, forgejo: build `environment-to-ini`, nixos/tests/forgejo: test `cfg.secrets` using /metrics endpoint
Date: Sun, 02 Jun 2024 19:56:51 +0000
Message-ID: <312523.rc1623643244@nixpkgs.nixlore.dev>
In-Reply-To: <312523.rc1623629144@nixpkgs.nixlore.dev>
References: <312523@nixpkgs.nixlore.dev> <312523.rc1623629144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312523#discussion_r1623643244
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/forgejo.nix b/nixos/modules/services/misc/forgejo.nix
> @@ -501,61 +584,15 @@ in
> [...]
> -              ''}
> -              chmod u-w '${runConfig}'
> +              config='${cfg.customDir}/conf/app.ini'
> +              cp -f '${format.generate "app.ini" cfg.settings}' "$config"
> +
> +              chmod u+w "$config"
> +              ${lib.getExe' cfg.package "environment-to-ini"} --config "$config"
> +              chmod u-w "$config"

This looks to me like you messed up something in your config.

From what I can tell, Forgejo only does that when both `oauth2.JWT_SECRET` and `oauth2.JWT_SECRET_URI` are missing or are invalid (e.g. wrong format, wrong length).

Can you please share your NixOS config, more than just a single line of logs, and, if you can, either your secret or how you generated it?
