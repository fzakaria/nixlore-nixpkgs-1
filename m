From: "purepani" <purepani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Thu, 24 Apr 2025 19:51:56 +0000
Message-ID: <361571.rc2059127453@nixpkgs.nixlore.dev>
In-Reply-To: <361571.rc2057513484@nixpkgs.nixlore.dev>
References: <361571@nixpkgs.nixlore.dev> <361571.rc2057513484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361571#discussion_r2059127453
X-GitHub-Login: purepani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pihole-ftl.nix b/nixos/modules/services/networking/pihole-ftl.nix
> @@ -0,0 +1,433 @@
> [...]
> +      type = types.path;
> +      default = "/etc/pihole";
> +      internal = true;
> +      description = ''
> +        Path for pihole configuration.
> +        pihole does not currently support any path other than /etc/pihole.
> +      '';
> +    };

I can imagine someone would want to use this option in there module definitions elsewhere, which is really the only reason to make it read only as opposed to internal(or, additionally to smooth out a future where it does become configurable).
