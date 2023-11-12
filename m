From: "Silver-Golden" <Silver-Golden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Sun, 12 Nov 2023 22:59:31 +0000
Message-ID: <265783.rc1390501334@nixpkgs.nixlore.dev>
In-Reply-To: <265783.rc1390324662@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev> <265783.rc1390324662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#discussion_r1390501334
X-GitHub-Login: Silver-Golden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/bitwarden-directory-connector.nix b/nixos/modules/services/security/bitwarden-directory-connector.nix
> @@ -0,0 +1,346 @@
> [...]
> +        };
> +        filter = mkOption {
> +          type = types.str;
> +          description = lib.mdDoc "Filter for groups.";
> +          example = "(cn=sales)";
> +        };
> +      };
> +    };

I see.

I can see that working really well for ``sync``/``sync_data``, however ``ldap_data`` contains a password, would not be wise to write that to the nix store.

I'll take a gender at it.
