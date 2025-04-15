From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/firewalld: init
Date: Tue, 15 Apr 2025 12:03:37 +0000
Message-ID: <398587.rc2044368528@nixpkgs.nixlore.dev>
In-Reply-To: <398587.patch.87882c1e3eb9@nixpkgs.nixlore.dev>
References: <398587@nixpkgs.nixlore.dev> <398587.patch.87882c1e3eb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398587#discussion_r2044368528
X-GitHub-Login: Aleksanaa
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

Let's call it "nixos-fw-default" and make it self-explanatory
