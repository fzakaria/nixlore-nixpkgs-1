From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-klipper-exporter: init at v0.11.2
Date: Wed, 23 Oct 2024 14:25:56 +0000
Message-ID: <348187.rc1812898628@nixpkgs.nixlore.dev>
In-Reply-To: <348187.rc1812096869@nixpkgs.nixlore.dev>
References: <348187@nixpkgs.nixlore.dev> <348187.rc1812096869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348187#discussion_r1812898628
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/klipper.nix b/nixos/modules/services/monitoring/prometheus/exporters/klipper.nix
> @@ -0,0 +1,55 @@
> [...]
> +  moonraker = config.services.moonraker;
> +in
> +{
> +  port = 9101;
> +  extraOpts = {
> +    package = lib.mkPackageOption pkgs "prometheus-klipper-exporter" { };
> +
> +    moonrakerApiKey = mkOption {

This is a good callout I didn’t consider. It probably shouldn’t be cleartext.
