From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gancio: init at 1.19.0
Date: Sun, 08 Sep 2024 08:06:53 +0000
Message-ID: <279011.rc1749129227@nixpkgs.nixlore.dev>
In-Reply-To: <279011.rc1747359246@nixpkgs.nixlore.dev>
References: <279011@nixpkgs.nixlore.dev> <279011.rc1747359246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279011#discussion_r1749129227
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

the integration test fails when changing user only because of the hardcoded `sudo -u gancio` in https://github.com/NixOS/nixpkgs/pull/279011/files#diff-2f1ee4652f3da848659b72a7b75f4866ad3ef8806b7bafa44caeb9598b7d4de1R78
If modified to the actual cutom user, the test succeed, so I don't think there is any issue with using a customized user for the service.
