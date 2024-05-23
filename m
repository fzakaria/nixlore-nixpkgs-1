From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grafanaPlugins.grafana-oncall-app: init at 1.5.1
Date: Thu, 23 May 2024 23:25:54 +0000
Message-ID: <291853.rc1612470419@nixpkgs.nixlore.dev>
In-Reply-To: <291853.patch.254dbdcc6296@nixpkgs.nixlore.dev>
References: <291853@nixpkgs.nixlore.dev> <291853.patch.254dbdcc6296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291853#discussion_r1612470419
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-oncall-app/default.nix b/pkgs/servers/monitoring/grafana/plugins/grafana-oncall-app/default.nix
> @@ -0,0 +1,13 @@
> [...]
> +grafanaPlugin {
> +  pname = "grafana-oncall-app";
> +  version = "1.5.1";
> +  zipHash = "sha256-3mC4TJ9ACM9e3e6UKI5vaDwXuW6RjbsOQFJU5v0wjk8=";
> +  meta = with lib; {
> +    description = "Developer-friendly incident response for Grafana";
> +    license = licenses.agpl3Only;
> +    maintainers = lib.teams.fslabs.members;

```suggestion
    maintainers = teams.fslabs.members;
```

`lib` is already in the scope due to `with lib;` in line 7.

Probably not worth going through another review cycle, but something I noticed only now.
