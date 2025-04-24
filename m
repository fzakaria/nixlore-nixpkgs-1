From: "averyvigolo" <averyvigolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Thu, 24 Apr 2025 19:20:35 +0000
Message-ID: <361571.rc2059087311@nixpkgs.nixlore.dev>
In-Reply-To: <361571.rc2057523869@nixpkgs.nixlore.dev>
References: <361571@nixpkgs.nixlore.dev> <361571.rc2057523869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361571#discussion_r2059087311
X-GitHub-Login: averyvigolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pihole-ftl.nix b/nixos/modules/services/networking/pihole-ftl.nix
> @@ -0,0 +1,433 @@
> [...]
> +      '';
> +      default = 0;
> +      example = "3";
> +    };
> +
> +    openFirewall = mkOption {
> +      type = types.bool;
> +      default = true;

I went looking through nixpkgs, it's a bit of a mixed bag as to whether these options default to true. Funnily the dnsmasq module doesn't even have an `openFirewall` option.

Really, pihole is pretty useless without at least the DHCP/DNS server being exposed to the local network. But better to be explicit about these things, I guess.

I'll change the default to false, and update the example config.
