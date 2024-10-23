From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-klipper-exporter: init at v0.11.2
Date: Wed, 23 Oct 2024 07:51:02 +0000
Message-ID: <348187.rc1812099049@nixpkgs.nixlore.dev>
In-Reply-To: <348187.patch.e13a31e4bfce@nixpkgs.nixlore.dev>
References: <348187@nixpkgs.nixlore.dev> <348187.patch.e13a31e4bfce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348187#discussion_r1812099049
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/klipper.nix b/nixos/modules/services/monitoring/prometheus/exporters/klipper.nix
> @@ -0,0 +1,55 @@
> [...]
> +          ];
> +        };
> +      }
> +    ]
> +    ++ [
> +      (mkIf config.services.moonraker.enable {
> +        after = [ "moonraker.service" ];
> +        requires = [ "moonraker.service" ];

not sure if requires is a good idea here? you don't want your exporter to fail, just because the app fails, right?
