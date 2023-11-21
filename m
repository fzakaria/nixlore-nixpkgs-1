From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add prometheus-mongodb-exporter
Date: Tue, 21 Nov 2023 16:43:32 +0000
Message-ID: <268991.rc1400881587@nixpkgs.nixlore.dev>
In-Reply-To: <268991.patch.b46ec2c40f10@nixpkgs.nixlore.dev>
References: <268991@nixpkgs.nixlore.dev> <268991.patch.b46ec2c40f10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268991#discussion_r1400881587
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/mongodb.nix b/nixos/modules/services/monitoring/prometheus/exporters/mongodb.nix
> @@ -0,0 +1,71 @@
> [...]
> +  serviceOpts = {
> +    serviceConfig = {
> +      DynamicUser = false;
> +      RuntimeDirectory = "prometheus-mongodb-exporter";
> +      ExecStart = ''
> +        ${pkgs.prometheus-mongodb-exporter}/bin/mongodb_exporter \
> +          --mongodb.uri=${cfg.uri}
> +          ${if cfg.collectAll then "--collect.all" else ""} \

```suggestion
          ${lib.optionalString cfg.collectAll then "--collect.all"} \
```
