From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-libvirt-exporter: init at 2.3.3 and add the prometheus module
Date: Sun, 01 Dec 2024 10:30:49 +0000
Message-ID: <283985.rc1864816176@nixpkgs.nixlore.dev>
In-Reply-To: <283985.patch.dff5a9370c71@nixpkgs.nixlore.dev>
References: <283985@nixpkgs.nixlore.dev> <283985.patch.dff5a9370c71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283985#discussion_r1864816176
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/libvirt.nix b/nixos/modules/services/monitoring/prometheus/exporters/libvirt.nix
> @@ -0,0 +1,26 @@
> [...]
> +      default = "qemu:///system";
> +      description = lib.mdDoc "Libvirt URI from which to extract metrics";
> +    };
> +  };
> +  serviceOpts = {
> +    serviceConfig = {
> +      ExecStart = ''
> +        ${pkgs.prometheus-libvirt-exporter}/bin/libvirt-exporter \

```suggestion
        ${lib.getExe pkgs.prometheus-libvirt-exporter} \
```
