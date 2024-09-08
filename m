From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gancio: init at 1.19.0
Date: Sun, 08 Sep 2024 08:18:52 +0000
Message-ID: <279011.rc1749133120@nixpkgs.nixlore.dev>
In-Reply-To: <279011.rc1747359246@nixpkgs.nixlore.dev>
References: <279011@nixpkgs.nixlore.dev> <279011.rc1747359246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279011#discussion_r1749133120
X-GitHub-Login: jbgi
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

Though I'm now seeing that lots of services only configure an actual system user if the user option is set to the default value. So we should maybe follow this convention?
