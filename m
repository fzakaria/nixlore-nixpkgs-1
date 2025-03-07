From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/beszel: init
Date: Fri, 07 Mar 2025 13:53:00 +0000
Message-ID: <380731.rc1985098170@nixpkgs.nixlore.dev>
In-Reply-To: <380731.patch.5dbf685defee@nixpkgs.nixlore.dev>
References: <380731@nixpkgs.nixlore.dev> <380731.patch.5dbf685defee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380731#discussion_r1985098170
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/beszel-hub.nix b/nixos/modules/services/monitoring/beszel-hub.nix
> @@ -0,0 +1,126 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +      wants = [ "network-online.target" ];
> +      after = [ "network-online.target" ];
> +      environment = cfg.environment;
> +
> +      serviceConfig = {
> +        ExecStart = ''
> +          ${cfg.package}/bin/beszel-hub serve --http='${cfg.host}:${toString cfg.port}'

```suggestion
          ${lib.getExe cfg.package} serve --http='${cfg.host}:${toString cfg.port}'
```
