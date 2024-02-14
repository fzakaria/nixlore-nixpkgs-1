From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] grafanaPlugins: fix update script/add some interesting data source plugins
Date: Wed, 14 Feb 2024 09:54:46 +0000
Message-ID: <288642.rc1489201419@nixpkgs.nixlore.dev>
In-Reply-To: <288642.patch.14a79288d9eb@nixpkgs.nixlore.dev>
References: <288642@nixpkgs.nixlore.dev> <288642.patch.14a79288d9eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288642#discussion_r1489201419
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-googlesheets-datasource/default.nix b/pkgs/servers/monitoring/grafana/plugins/grafana-googlesheets-datasource/default.nix
> @@ -0,0 +1,13 @@
> +{ grafanaPlugin, lib }:
> +
> +grafanaPlugin rec {
> +  pname = "grafana-googlesheets-datasource";
> +  version = "1.2.5";
> +  zipHash = "sha256-AzH1rZFqEH8sovZZfJykvsEmCedEZWigQFHWHl6/PdE=";

This zipHash repeats a few times and I can't figure out how to get the update script to fetch the right thing. It looks like `nix-prefetch-url` fails with a HTTP 400 for these, while it works fine if I just curl.
