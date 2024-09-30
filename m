From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] grafanaPlugins: fix update script/add some interesting data source plugins
Date: Mon, 30 Sep 2024 15:00:51 +0000
Message-ID: <288642.rc1781307161@nixpkgs.nixlore.dev>
In-Reply-To: <288642.patch.6a6de85a7577@nixpkgs.nixlore.dev>
References: <288642@nixpkgs.nixlore.dev> <288642.patch.6a6de85a7577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288642#discussion_r1781307161
X-GitHub-Login: Ma27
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

Fails with

```
grafana-oncall-app-vv1.9.26.zip> trying https://grafana.com/api/plugins/grafana-oncall-app/versions/vv1.9.26/download
grafana-oncall-app-vv1.9.26.zip>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
grafana-oncall-app-vv1.9.26.zip>                                  Dload  Upload   Total   Spent    Left  Speed
grafana-oncall-app-vv1.9.26.zip>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
grafana-oncall-app-vv1.9.26.zip> curl: (22) The requested URL returned error: 404
grafana-oncall-app-vv1.9.26.zip> error: cannot download grafana-oncall-app-vv1.9.26.zip from any mirror
```

I believe this is a bug in the update script?
