From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-signal: add module
Date: Tue, 02 Apr 2024 19:32:34 +0000
Message-ID: <277368.rc1548508248@nixpkgs.nixlore.dev>
In-Reply-To: <277368.rc1437795184@nixpkgs.nixlore.dev>
References: <277368@nixpkgs.nixlore.dev> <277368.rc1437795184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277368#discussion_r1548508248
X-GitHub-Login: symphorien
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

I'm not sure mkDefaults works, when trying do deploy this I had a conflict over services.mautrix-signal.settings.appservice.database
