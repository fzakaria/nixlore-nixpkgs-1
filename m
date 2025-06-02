From: "jhol" <jhol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/linkwarden: init module, linkwarden: init at 2.13.0
Date: Mon, 02 Jun 2025 16:45:10 +0000
Message-ID: <347353.rc2121677340@nixpkgs.nixlore.dev>
In-Reply-To: <347353.rc2119629978@nixpkgs.nixlore.dev>
References: <347353@nixpkgs.nixlore.dev> <347353.rc2119629978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347353#discussion_r2121677340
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

In my use case using sops-nix, I only have password-files. I guess I could have a script which builds the environment files from password-files at launch via systemd, but this is all rather awkward, and not something general users should have to deal with IMHO.
