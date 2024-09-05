From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-redfish-exporter: init at 0.11.0
Date: Thu, 05 Sep 2024 04:11:52 +0000
Message-ID: <336384.rc1744774894@nixpkgs.nixlore.dev>
In-Reply-To: <336384.patch.6f73ee094bc6@nixpkgs.nixlore.dev>
References: <336384@nixpkgs.nixlore.dev> <336384.patch.6f73ee094bc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336384#discussion_r1744774894
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/redfish.nix b/nixos/modules/services/monitoring/prometheus/exporters/redfish.nix
> @@ -0,0 +1,79 @@
> [...]
> +      '';
> +    };
> +  };
> +
> +  serviceOpts = {
> +    serviceConfig = {
> +      ExecStart = ''
> +        ${pkgs.prometheus-redfish-exporter}/bin/redfish_exporter \

```suggestion
        ${lib.getExe pkgs.prometheus-redfish-exporter} \
```
