From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus-exporters/deluge: fix null coercion when using `delugePassword`
Date: Wed, 04 Feb 2026 23:37:32 +0000
Message-ID: <424537.rc2766419598@nixpkgs.nixlore.dev>
In-Reply-To: <424537.patch.c159284c0343@nixpkgs.nixlore.dev>
References: <424537@nixpkgs.nixlore.dev> <424537.patch.c159284c0343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424537#discussion_r2766419598
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
> @@ -571,6 +571,22 @@ in
> [...]
> +          config.services.prometheus.exporters.deluge.enable
> +          && config.services.prometheus.exporters.deluge.delugePasswordFile != null
> +        )
> +        {
> +          system.activationScripts = {
> +            deluge-exporter.text = ''
> +              mkdir -p /etc/deluge-exporter
> +              echo "DELUGE_PASSWORD=$(cat ${config.services.prometheus.exporters.deluge.delugePasswordFile})" > /etc/deluge-exporter/password

This is really ugly. Can't we just symlink the password file to /etc/ or change the settings of the exporter to read the file directly?
