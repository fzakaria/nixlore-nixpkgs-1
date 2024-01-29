From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/netmaker: init alongside it's dependencies
Date: Mon, 29 Jan 2024 15:48:15 +0000
Message-ID: <283768.rc1469798503@nixpkgs.nixlore.dev>
In-Reply-To: <283768.rc1469579122@nixpkgs.nixlore.dev>
References: <283768@nixpkgs.nixlore.dev> <283768.rc1469579122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283768#discussion_r1469798503
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netmaker/netmaker.nix b/nixos/modules/services/networking/netmaker/netmaker.nix
> @@ -0,0 +1,787 @@
> [...]
> +            get() {
> +              test -n "''${info:-}" || info="$(nmctl server info -o json | jq -c)"
> +              jq -r "$@" <<<"$info"
> +            }
> +
> +            export MQTTUI_PASSWORD="''${MQTTUI_PASSWORD:-"$(get '.MQPassword')"}"
> +            export MQTTUI_USERNAME="''${MQTTUI_USERNAME:-"$(get '.MQUserName')"}"
> +            export MQTTUI_BROKER="''${MQTTUI_BROKER:-"$(get '.Broker')"}"

I considered sourcing the configuration files, but then it would include a lot more collateral envvars. I used it to debug actual `netclient` permissions so getting server config the same way as `netclient` made the most sense.
