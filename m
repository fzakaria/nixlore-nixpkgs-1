From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/firewalld: init
Date: Tue, 15 Apr 2025 12:49:20 +0000
Message-ID: <398587.rc2044451653@nixpkgs.nixlore.dev>
In-Reply-To: <398587.rc2044368528@nixpkgs.nixlore.dev>
References: <398587@nixpkgs.nixlore.dev> <398587.rc2044368528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398587#discussion_r2044451653
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewall-firewalld.nix b/nixos/modules/services/networking/firewall-firewalld.nix
> @@ -0,0 +1,39 @@
> [...]
> +            LogDenied =
> +              if cfg.logRefusedConnections then
> +                (if cfg.logRefusedUnicastsOnly then "unicast" else "all")
> +              else
> +                "off";
> +          };
> +          zones = {
> +            nixos = {

Certainly, it's also what the existing firewall rules are using.
