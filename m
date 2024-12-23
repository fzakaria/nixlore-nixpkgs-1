From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] icmptx: init at 0.2-unstable-2023-11-07
Date: Mon, 23 Dec 2024 02:23:31 +0000
Message-ID: <357574.rc1895167306@nixpkgs.nixlore.dev>
In-Reply-To: <357574.patch.45a31bb6f1e8@nixpkgs.nixlore.dev>
References: <357574@nixpkgs.nixlore.dev> <357574.patch.45a31bb6f1e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357574#discussion_r1895167306
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/icmptx.nix b/nixos/modules/services/networking/icmptx.nix
> @@ -0,0 +1,199 @@
> [...]
> +      })
> +
> +      (lib.mkIf (cfg.server.enable) {
> +        assertions = [
> +          {
> +            assertion = builtins.hasAttr "40-${cfg.server.tun}" config.systemd.network.networks;
> +            message = ''
> +              You need to manually configure the tunnel interface of ICMPTX, for example by setting `networking.interfaces.''${config.services.icmptx.server.tun}".ipv4.addresses = [{ address = "10.0.3.1"; prefixLength = 24; }]` or by using the appripriate networkd-specific options.

```suggestion
              You need to manually configure the tunnel interface of ICMPTX, for example by setting `networking.interfaces.''${config.services.icmptx.server.tun}".ipv4.addresses = [{ address = "10.0.3.1"; prefixLength = 24; }]` or by using the appropriate networkd-specific options.
```
