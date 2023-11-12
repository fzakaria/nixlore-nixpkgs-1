From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Sun, 12 Nov 2023 03:38:13 +0000
Message-ID: <265783.rc1390324662@nixpkgs.nixlore.dev>
In-Reply-To: <265783.r1726166098@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev> <265783.r1726166098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#discussion_r1390324662
X-GitHub-Login: tejing1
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

This seems to scream for a `settings`-style option or three which just gets thrown at `builtins.toJSON`, unless you really want to type-verify every last bit of this for some reason. It would be more future-proof and flexible if users could add any json data they wanted to these data structures.
