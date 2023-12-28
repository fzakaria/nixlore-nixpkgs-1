From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-signal: add module
Date: Thu, 28 Dec 2023 17:22:36 +0000
Message-ID: <277368.rc1437795184@nixpkgs.nixlore.dev>
In-Reply-To: <277368.patch.346d23fdf267@nixpkgs.nixlore.dev>
References: <277368@nixpkgs.nixlore.dev> <277368.patch.346d23fdf267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277368#discussion_r1437795184
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-signal.nix b/nixos/modules/services/matrix/mautrix-signal.nix
> @@ -0,0 +1,208 @@
> [...]
> +
> +    users.groups.mautrix-signal = { };
> +
> +    services.mautrix-signal.settings = lib.mkMerge (map mkDefaults [
> +      defaultConfig
> +      # Note: this is defined here to avoid the docs depending on `config`
> +      { homeserver.domain = config.services.matrix-synapse.settings.server_name; }
> +    ]);

the default of `services.mautrix-signal.settings` already was declared as `defaultConfig` in line 57. Wouldn't it suffice to just
`services.mautrix-signal.settings.homeserver.domain = ...`
here?
