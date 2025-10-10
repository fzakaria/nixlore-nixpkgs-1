From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/beszel: init
Date: Fri, 10 Oct 2025 00:24:43 +0000
Message-ID: <380731.rc2418236315@nixpkgs.nixlore.dev>
In-Reply-To: <380731.patch.5dbf685defee@nixpkgs.nixlore.dev>
References: <380731@nixpkgs.nixlore.dev> <380731.patch.5dbf685defee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380731#discussion_r2418236315
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/beszel-hub.nix b/nixos/modules/services/monitoring/beszel-hub.nix
> @@ -0,0 +1,109 @@
> [...]
> +      environment = cfg.environment;
> +
> +      serviceConfig = {
> +        ExecStart = ''
> +          ${cfg.package}/bin/beszel-hub serve --http='${cfg.host}:${toString cfg.port}'
> +        '';
> +
> +        EnvironmentFile = cfg.environmentFile;

```suggestion
        EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
```
