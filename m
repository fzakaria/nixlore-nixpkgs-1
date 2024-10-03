From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tailscale-derper: init
Date: Thu, 03 Oct 2024 17:06:13 +0000
Message-ID: <306533.rc1786561948@nixpkgs.nixlore.dev>
In-Reply-To: <306533.rc1784605547@nixpkgs.nixlore.dev>
References: <306533@nixpkgs.nixlore.dev> <306533.rc1784605547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306533#discussion_r1786561948
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale-derper.nix b/nixos/modules/services/networking/tailscale-derper.nix
> @@ -0,0 +1,130 @@
> [...]
> +          servers."127.0.0.1:${toString cfg.port}" = { };
> +          extraConfig = ''
> +            keepalive 64;
> +          '';
> +        };
> +        virtualHosts."${cfg.domain}" = {
> +          addSSL = true;
> +          enableACME = true;

addSSL is necessary, ACME can indeed be done via acmehost.
