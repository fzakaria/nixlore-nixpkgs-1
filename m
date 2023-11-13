From: "Silver-Golden" <Silver-Golden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Mon, 13 Nov 2023 01:22:50 +0000
Message-ID: <265783.rc1390543518@nixpkgs.nixlore.dev>
In-Reply-To: <265783.rc1390535909@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev> <265783.rc1390535909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#discussion_r1390543518
X-GitHub-Login: Silver-Golden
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

Tried both of those out and neither worked so I did a search on other modules.  
Found  ``freeformType = with types; attrsOf anything;`` and that works as I would expect it to.

Any recommendation against it?
