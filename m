From: "averyvigolo" <averyvigolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Thu, 24 Apr 2025 21:02:22 +0000
Message-ID: <361571.rc2059227540@nixpkgs.nixlore.dev>
In-Reply-To: <361571.rc2057523869@nixpkgs.nixlore.dev>
References: <361571@nixpkgs.nixlore.dev> <361571.rc2057523869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361571#discussion_r2059227540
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

No reverse proxy involved in the module, the pihole-FTL daemon acts as a webserver itself.

So the option is to open the webserver's ports for external access. As mentioned before, I've left any reverse proxy setup as an exercise to the user.

Edit: ah I see what you mean: _if_ a user puts it behind a reverse proxy, _then_ they won't want to open the ports directly
