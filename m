From: "jhol" <jhol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/linkwarden: init module, linkwarden: init at 2.13.0
Date: Mon, 02 Jun 2025 16:25:14 +0000
Message-ID: <347353.rc2121637116@nixpkgs.nixlore.dev>
In-Reply-To: <347353.rc2119629978@nixpkgs.nixlore.dev>
References: <347353@nixpkgs.nixlore.dev> <347353.rc2119629978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347353#discussion_r2121637116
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

If I understand correctly, an environment file would have `KEY=PASSWORD` in it. Whereas this prevents sharing the file with other parts of the system which expect a file which only contains `PASSWORD`.

Having `xxxFile` options for the database password (at least) would be more ergonomic to have. For example [services.forgejo.database.passwordFile](https://search.nixos.org/options?channel=25.05&show=services.forgejo.database.passwordFile&from=0&size=50&sort=relevance&type=packages&query=forgejo)

Forgejo also has a catch-all secrets configuration: [services.forgejo.secrets](https://search.nixos.org/options?channel=25.05&show=services.forgejo.secrets&from=0&size=50&sort=relevance&type=packages&query=forgejo), which has multiple password files as an attr-set.

I think a design like this would be better.
