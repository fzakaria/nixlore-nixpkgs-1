From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] grafanaPlugins: fix update script/add some interesting data source plugins
Date: Fri, 04 Oct 2024 18:41:09 +0000
Message-ID: <288642.rc1788144330@nixpkgs.nixlore.dev>
In-Reply-To: <288642.rc1781307161@nixpkgs.nixlore.dev>
References: <288642@nixpkgs.nixlore.dev> <288642.rc1781307161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288642#discussion_r1788144330
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-oncall-app/default.nix b/pkgs/servers/monitoring/grafana/plugins/grafana-oncall-app/default.nix
> @@ -3,8 +3,8 @@
>  grafanaPlugin {
>    pname = "grafana-oncall-app";
>    versionPrefix = "v";
> -  version = "1.8.5";
> -  zipHash = "sha256-HuZYHPTWm0EPKQbmapALK2j+PzM+J7gcWM9w8vU2yI0=";
> +  version = "v1.9.26";
> +  zipHash = "sha256-SMXjyU3OCHfUVPrSbgKkpXF/Hk6J8LpUg+kjJZNc/bE=";

Yeah, the common package thingy does weird stuff with `versionPrefix` and I'm not sure if its the responsibility of the updated script or `update-package-version` to deal with it.

Regardless it seems like in the time between my update and your review the upstream has yet again dropped the `v` prefix so I don't think there is any action necessary besides just removing `versionPrefix` from the package.
