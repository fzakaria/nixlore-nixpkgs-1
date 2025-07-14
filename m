From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus-exporters/deluge: fix null coercion when using `delugePassword`
Date: Mon, 14 Jul 2025 01:54:12 +0000
Message-ID: <424537.rc2203703550@nixpkgs.nixlore.dev>
In-Reply-To: <424537.rc2203637110@nixpkgs.nixlore.dev>
References: <424537@nixpkgs.nixlore.dev> <424537.rc2203637110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424537#discussion_r2203703550
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
> @@ -569,14 +569,17 @@ in
> [...]
> +        (
> +          config.services.prometheus.exporters.deluge.enable
> +          && config.services.prometheus.exporters.deluge.delugePasswordFile != null
> +        )
> +        {
> +          environment.etc."deluge-exporter/password".text = ''
> +            DELUGE_PASSWORD=${builtins.readFile config.services.prometheus.exporters.deluge.delugePasswordFile}
>            '';

Ahh, I hadn't been aware of the purpose of `system.activationScripts`'s usage here. With this in mind I'll revert it back to use that with the only change being the null coercion fix.

Thanks for your insight
