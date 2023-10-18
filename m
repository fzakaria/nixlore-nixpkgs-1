From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] homeassistant-satellite: init at 2.3.0
Date: Wed, 18 Oct 2023 23:44:45 +0000
Message-ID: <261931.rc1364696979@nixpkgs.nixlore.dev>
In-Reply-To: <261931.patch.95856e526efd@nixpkgs.nixlore.dev>
References: <261931@nixpkgs.nixlore.dev> <261931.patch.95856e526efd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261931#discussion_r1364696979
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/homeassistant-satellite.nix b/nixos/modules/services/home-automation/homeassistant-satellite.nix
> @@ -0,0 +1,149 @@
> [...]
> +        DynamicUser = true;
> +        User = "homeassistant-satellite";
> +        # https://github.com/rhasspy/hassio-addons/blob/master/assist_microphone/rootfs/etc/s6-overlay/s6-rc.d/assist_microphone/run
> +        ExecStart = ''
> +          ${package}/bin/homeassistant-satellite \
> +            --host ${cfg.host} \
> +            --port ${cfg.port} \
> +            --token "$(cat ${cfg.token})" \

```suggestion
            --token-file ${cfg.tokenFile} \
```
