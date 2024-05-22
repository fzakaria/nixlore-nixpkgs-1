From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grafanaPlugins.grafana-oncall-app: init at 1.5.1
Date: Wed, 22 May 2024 16:21:53 +0000
Message-ID: <291853.rc1610290152@nixpkgs.nixlore.dev>
In-Reply-To: <291853.patch.254dbdcc6296@nixpkgs.nixlore.dev>
References: <291853@nixpkgs.nixlore.dev> <291853.patch.254dbdcc6296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291853#discussion_r1610290152
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-oncall-app/default.nix b/pkgs/servers/monitoring/grafana/plugins/grafana-oncall-app/default.nix
> @@ -0,0 +1,15 @@
> [...]
> +  zipHash = {
> +    x86_64-linux = "sha256-DOQ3W77fhLedgXH1VHW/JTjnDi0PxeASdsSAsnyG2xg=";
> +  };
> +  meta = with lib; {
> +    description = "Developer-friendly incident response for Grafana";
> +    license = licenses.agpl3Only;
> +    maintainers = lib.teams.fslabs.members;
> +    platforms = attrNames zipHash;

```suggestion
    platforms = platforms.unix;
```
