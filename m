From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] icmptx: init at 0.2-unstable-2023-11-07
Date: Wed, 25 Dec 2024 13:51:18 +0000
Message-ID: <357574.rc1897376905@nixpkgs.nixlore.dev>
In-Reply-To: <357574.rc1895166891@nixpkgs.nixlore.dev>
References: <357574@nixpkgs.nixlore.dev> <357574.rc1895166891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357574#discussion_r1897376905
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/icmptx.nix b/nixos/modules/services/networking/icmptx.nix
> @@ -0,0 +1,199 @@
> [...]
> +      })
> +
> +      (lib.mkIf (cfg.client.enable) {
> +        assertions = [
> +          {
> +            assertion = builtins.hasAttr "40-${cfg.client.tun}" config.systemd.network.networks;
> +            message = ''
> +              You need to manually configure the tunnel interface of ICMPTX, for example by setting `networking.interfaces.''${config.services.icmptx.client.tun}".ipv4.addresses = [{ address = "10.0.3.2"; prefixLength = 24; }]` or by using the appripriate networkd-specific options.

Thanks for noticing!
