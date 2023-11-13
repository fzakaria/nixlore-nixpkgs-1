From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Mon, 13 Nov 2023 01:05:20 +0000
Message-ID: <265783.rc1390535909@nixpkgs.nixlore.dev>
In-Reply-To: <265783@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#discussion_r1390535909
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/bitwarden-directory-connector.nix b/nixos/modules/services/security/bitwarden-directory-connector.nix
> @@ -0,0 +1,343 @@
> [...]
> +      default = "*:0,15,30,45";
> +      description = lib.mdDoc "When to run the connector, OnCalendar syntax.";
> +    };
> +
> +    ldap = mkOption {
> +      description = lib.mdDoc "Options to configurate LDAP.";
> +      type = types.submodule {
> +        freeformType = semanticConfType;

The whole `semanticConfType` thing is specific to the nix settings usage. Sorry, I probably should have explained more clearly.

`freeformType` is essentially setting a type for the whole submodule, so you can allow things to be set outside of the declared options so long as the whole submodule fits that type in the end.

Here you'd want it to be `freeformType = pkgs.formats.json {};` (or possibly `freeformType = types.attrsOf (pkgs.formats.json {});` if it doesn't like the first version. `freeformType` might need it to be an attrs at the top level. I don't remember.)

Don't forget to remove the definition above, too.
