From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grafanaPlugins: use API to generate plugins.nix
Date: Mon, 04 Dec 2023 13:51:27 +0000
Message-ID: <272033.rc1413901226@nixpkgs.nixlore.dev>
In-Reply-To: <272033.patch.c510ed9904a9@nixpkgs.nixlore.dev>
References: <272033@nixpkgs.nixlore.dev> <272033.patch.c510ed9904a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272033#discussion_r1413901226
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/grafana/plugins/update-grafana-plugins.sh b/pkgs/servers/monitoring/grafana/plugins/update-grafana-plugins.sh
> @@ -0,0 +1,36 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl jq
> +
> +set -eu -o pipefail
> +
> +curl "https://grafana.com/api/plugins" | jq -r '

Whenever possible, please don't output Nix. Output JSON instead, and consume the JSON from Nix. This should be a transformation on the API JSON to something that's slightly easier for us to consume in Nix.

My treatise is that Nix is a programming language, and in most cases should be written by humans unless it's impossible to do something otherwise. This sort of data is data interchange, and should be conveyed via a data interchange format that doesn't allow the level of chicanery that a full programming language allows for. This also allows us to, for some plugins, consume them from source if someone wants to put that effort in.

I think that actually makes the jq expression slightly neater, in any case :)
