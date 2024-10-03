From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-frr-exporter: init prometheus exporter module
Date: Thu, 03 Oct 2024 18:40:10 +0000
Message-ID: <313651.rc1786692933@nixpkgs.nixlore.dev>
In-Reply-To: <313651.patch.578c5b6583b2@nixpkgs.nixlore.dev>
References: <313651@nixpkgs.nixlore.dev> <313651.patch.578c5b6583b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313651#discussion_r1786692933
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/frr.nix b/nixos/modules/services/monitoring/prometheus/exporters/frr.nix
> @@ -0,0 +1,48 @@
> [...]
> +    };
> +  };
> +  serviceOpts = {
> +    serviceConfig = {
> +      DynamicUser = false;
> +      RuntimeDirectory = "prometheus-frr-exporter";
> +      ExecStart = ''
> +        ${pkgs.prometheus-frr-exporter}/bin/frr_exporter \

```suggestion
        ${lib.getExe pkgs.prometheus-frr-exporter} \
```
