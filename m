From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus: abbility to add downstream exporters
Date: Sat, 13 Jul 2024 13:25:58 +0000
Message-ID: <298171.rc1676825359@nixpkgs.nixlore.dev>
In-Reply-To: <298171.patch.67d346966d93@nixpkgs.nixlore.dev>
References: <298171@nixpkgs.nixlore.dev> <298171.patch.67d346966d93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298171#discussion_r1676825359
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters.md b/nixos/modules/services/monitoring/prometheus/exporters.md
> @@ -183,3 +183,20 @@ in
> [...]
> +First create the exporter file, `EXPORTER-exporter.nix` as you would with an upstream exporter
> +
> +Then create a module that imports the exporter
> +
> +```nix
> +{ modulesPath, ... }: {
> +  imports = [
> +    (import "${modulesPath}/services/monitoring/prometheus/mk-downstream-exporter.nix" {

Could this be exposed under `utils` or such, instead of hardcoding that path in every caller?
