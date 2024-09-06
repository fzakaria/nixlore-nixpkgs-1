From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gancio: init at 1.19.0
Date: Fri, 06 Sep 2024 15:58:18 +0000
Message-ID: <279011.rc1747359246@nixpkgs.nixlore.dev>
In-Reply-To: <279011.patch.f5e44554c4ef@nixpkgs.nixlore.dev>
References: <279011@nixpkgs.nixlore.dev> <279011.patch.f5e44554c4ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279011#discussion_r1747359246
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/gancio.nix b/nixos/modules/services/web-apps/gancio.nix
> @@ -0,0 +1,280 @@
> [...]
> +      '';
> +    };
> +
> +    user = mkOption {
> +      type = types.str;
> +      description = "The user (and PostgreSQL database name) used to run the gancio server";
> +      default = "gancio";
> +    };

What's the motivation to have the user configurable? Imo it only adds another unnecessary moving part, also the integration test currently fails if you change this value. Can we just remove this and hardcode it to `gancio`?
