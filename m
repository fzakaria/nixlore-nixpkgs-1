From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/netmaker: init alongside it's dependencies
Date: Mon, 29 Jan 2024 14:01:39 +0000
Message-ID: <283768.rc1469636428@nixpkgs.nixlore.dev>
In-Reply-To: <283768.rc1469579122@nixpkgs.nixlore.dev>
References: <283768@nixpkgs.nixlore.dev> <283768.rc1469579122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283768#discussion_r1469636428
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

we have the username, but not the password which gets generated on the first run with configuration script so can as well pull the whole thing from the server.
