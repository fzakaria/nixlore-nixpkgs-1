From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-signal: add module
Date: Sat, 04 May 2024 11:44:45 +0000
Message-ID: <277368.rc1589970874@nixpkgs.nixlore.dev>
In-Reply-To: <277368.rc1437795184@nixpkgs.nixlore.dev>
References: <277368@nixpkgs.nixlore.dev> <277368.rc1437795184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277368#discussion_r1589970874
X-GitHub-Login: niklaskorz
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

@symphorien I changed the settings option to apply updates recursively and now only set the homeserver config here using mkDefaults. Works fine in my setup, does this work on your end too?
