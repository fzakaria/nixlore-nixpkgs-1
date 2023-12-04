From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grafanaPlugins: use API to generate plugins.nix
Date: Mon, 04 Dec 2023 13:55:54 +0000
Message-ID: <272033.rc1413907824@nixpkgs.nixlore.dev>
In-Reply-To: <272033.rc1413901226@nixpkgs.nixlore.dev>
References: <272033@nixpkgs.nixlore.dev> <272033.rc1413901226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272033#discussion_r1413907824
X-GitHub-Login: bouk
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

Yeah fair enough, I can change it to write to a plugins.json and then do the transform from nix
