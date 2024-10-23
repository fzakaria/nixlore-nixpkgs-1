From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-klipper-exporter: init at v0.11.2
Date: Wed, 23 Oct 2024 14:25:21 +0000
Message-ID: <348187.rc1812897418@nixpkgs.nixlore.dev>
In-Reply-To: <348187.rc1812099049@nixpkgs.nixlore.dev>
References: <348187@nixpkgs.nixlore.dev> <348187.rc1812099049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348187#discussion_r1812897418
X-GitHub-Login: Wulfsta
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

I chose to include this because moonraker being enabled implies that the exporter is running on the same machine that runs the printer. It makes sense to me in that case to await the API server this relies on to be available.
