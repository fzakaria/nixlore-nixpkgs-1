From: "jhol" <jhol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/linkwarden: init module, linkwarden: init at 2.13.0
Date: Sun, 01 Jun 2025 21:47:45 +0000
Message-ID: <347353.rc2119629978@nixpkgs.nixlore.dev>
In-Reply-To: <347353.patch.0bf693cb0fb9@nixpkgs.nixlore.dev>
References: <347353@nixpkgs.nixlore.dev> <347353.patch.0bf693cb0fb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347353#discussion_r2119629978
X-GitHub-Login: jhol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/linkwarden.nix b/nixos/modules/services/web-apps/linkwarden.nix
> @@ -0,0 +1,224 @@
> [...]
> +
> +    secretsFile = mkOption {
> +      type = types.str // {
> +        # We don't want users to be able to pass a path literal here but
> +        # it should look like a path.
> +        check = it: lib.isString it && lib.types.path.check it;
> +      };
> +      example = "/run/secrets/linkwarden";

I think it would be better to compose the secrets together from fine-grained secrets files for each individual secret. The reason being that I want to have one secret-file containing the SAML client secret as used by Authelia, for example. I want to have a different secret file for the login that is shared with PostgreSQL.

This would be typical usage with sops-nix.
