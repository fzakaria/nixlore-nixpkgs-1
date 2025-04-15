From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/firewalld: init
Date: Tue, 15 Apr 2025 15:26:23 +0000
Message-ID: <398587.rc2044906759@nixpkgs.nixlore.dev>
In-Reply-To: <398587.rc2044881969@nixpkgs.nixlore.dev>
References: <398587@nixpkgs.nixlore.dev> <398587.rc2044881969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398587#discussion_r2044906759
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewalld/zone.nix b/nixos/modules/services/networking/firewalld/zone.nix
> @@ -0,0 +1,261 @@
> [...]
> +          default = [ ];
> +        };
> +      };
> +    });
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    services.firewalld.zones = {

The original intent is that a user may want to override part of the configurations of firewalld's builtin zones.  For this PR per se I was thinking about reusing the trusted zone for trustedInterfaces.  However I'm open to use something else like nixos-fw-trusted if that's more reasonable.
