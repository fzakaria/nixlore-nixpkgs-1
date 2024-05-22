From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grafanaPlugins.grafana-oncall-app: init at 1.5.1
Date: Wed, 22 May 2024 16:21:29 +0000
Message-ID: <291853.rc1610289603@nixpkgs.nixlore.dev>
In-Reply-To: <291853.patch.254dbdcc6296@nixpkgs.nixlore.dev>
References: <291853@nixpkgs.nixlore.dev> <291853.patch.254dbdcc6296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291853#discussion_r1610289603
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-oncall-app/default.nix b/pkgs/servers/monitoring/grafana/plugins/grafana-oncall-app/default.nix
> @@ -0,0 +1,15 @@
> +{ grafanaPlugin, lib }:
> +
> +grafanaPlugin rec {
> +  pname = "grafana-oncall-app";
> +  version = "1.5.0";
> +  zipHash = {
> +    x86_64-linux = "sha256-DOQ3W77fhLedgXH1VHW/JTjnDi0PxeASdsSAsnyG2xg=";
> +  };

Your previous version had hashes for all 4 architectures, not just `x86_64-linux`.

But given this plugin does not contain precompiled (architecture-specific) binaries and

https://grafana.com/api/plugins/grafana-oncall-app/versions/1.5.0/download?os=linux&arch=amd64
and
https://grafana.com/api/plugins/grafana-oncall-app/versions/1.5.0/download

return exactly the same ZIP, file structure, contents and recursive NAR hash, this should probably use

```suggestion
  zipHash = "sha256-DOQ3W77fhLedgXH1VHW/JTjnDi0PxeASdsSAsnyG2xg=";
```
instead.
