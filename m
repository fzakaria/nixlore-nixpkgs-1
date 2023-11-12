From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Sun, 12 Nov 2023 23:03:35 +0000
Message-ID: <265783.rc1390502346@nixpkgs.nixlore.dev>
In-Reply-To: <265783.rc1390324662@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev> <265783.rc1390324662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#discussion_r1390502346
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

Proper handling of a password requires the ability to read it from a path at runtime. That would allow integration with secret systems like sops-nix and agenix, and keep it out of the store.

It doesn't necessarily invalidate using this scheme for `ldap_data`, though, it just means you need to shove an extra attribute in there with `jq` in `ExecStartPre` (which you needed to do anyway, to properly handle secrets).
