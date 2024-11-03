From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/prometheus: add mqtt-exporter
Date: Sun, 03 Nov 2024 13:30:06 +0000
Message-ID: <289395.rc1826983293@nixpkgs.nixlore.dev>
In-Reply-To: <289395.patch.2acc732b6a1d@nixpkgs.nixlore.dev>
References: <289395@nixpkgs.nixlore.dev> <289395.patch.2acc732b6a1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289395#discussion_r1826983293
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/mqtt.nix b/nixos/modules/services/monitoring/prometheus/exporters/mqtt.nix
> @@ -0,0 +1,140 @@
> [...]
> +      ZIGBEE2MQTT_AVAILABILITY = toConfigBoolean cfg.zigbee2MqttAvailability;
> +      ZWAVE_TOPIC_PREFIX = cfg.zwaveTopicPrefix;
> +      ESPHOME_TOPIC_PREFIXES = toConfigList cfg.esphomeTopicPrefixes;
> +      HUBITAT_TOPIC_PREFIXES = toConfigList cfg.hubitatTopicPrefixes;
> +    };
> +    serviceConfig = {
> +      EnvironmentFile = mkIf (cfg.environmentFile != null) cfg.environmentFile;
> +      ExecStart = "${pkgs.mqtt-exporter}/bin/mqtt-exporter";

```suggestion
      ExecStart = "${lib.getExe pkgs.mqtt-exporter}";
```
