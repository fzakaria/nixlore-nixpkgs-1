From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafanaPlugins.victoriametrics-logs-datasource: init at 0.14.3
Date: Fri, 31 Jan 2025 18:26:45 +0000
Message-ID: <376400.rc1937747885@nixpkgs.nixlore.dev>
In-Reply-To: <376400.patch.b6ed862e6577@nixpkgs.nixlore.dev>
References: <376400@nixpkgs.nixlore.dev> <376400.patch.b6ed862e6577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376400#discussion_r1937747885
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/grafana/plugins/victoriametrics-logs-datasource/default.nix b/pkgs/servers/monitoring/grafana/plugins/victoriametrics-logs-datasource/default.nix
> @@ -0,0 +1,16 @@
> [...]
> +  version = "0.14.3";
> +  zipHash = "sha256-g/ntmNyWJ9h/eYpZ0gqiESvVfm2fU6/Ci8R7FHIV7AQ=";
> +  meta = with lib; {
> +    description = "Grafana datasource for VictoriaLogs";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ samw ];
> +    platforms = platforms.unix;
> +  };

```suggestion
  meta = with lib; {
    description = "Grafana datasource for VictoriaLogs";
    license = licenses.asl20;
    maintainers = with maintainers; [ samw ];
    platforms = platforms.unix;
  };
```
```suggestion
  meta = {
    description = "Grafana datasource for VictoriaLogs";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ samw ];
    platforms = lib.platforms.unix;
  };
```

we might want to avoid `with lib;` on meta. see https://github.com/NixOS/nixpkgs/issues/371862
