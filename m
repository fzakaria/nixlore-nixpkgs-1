From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Sun, 12 Nov 2023 22:27:08 +0000
Message-ID: <265783.rc1390495953@nixpkgs.nixlore.dev>
In-Reply-To: <265783.rc1390324662@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev> <265783.rc1390324662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#discussion_r1390495953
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

You've recreated an entire schema for a json datastructure here, which you aren't really looking inside, but just passing on near-verbatim to the underlying program. If the underlying program adds a field, your schema has to be updated to match that, or people can't use the module with the new feature. Why not just handle the whole datastructure as a single object?

What I'm suggesting is having 2 options, `sync` and `ldap`, both of type `pkgs.formats.json {}`, which are simply passed unmodified to `builtins.toJSON` to create `sync_data` and `ldap_data`.

If you want to document the available fields that people would often use, you can follow the example of `nix.settings` (defined [here](https://github.com/NixOS/nixpkgs/blob/nixos-23.05/nixos/modules/config/nix.nix#L169-L171)) and use a submodule with `freeformType`, so that you can list some suboptions, but the user can add ones you haven't listed.

You will need to clean up a couple of things to do this, like moving `sync.interval` out of the `sync` section, since you're treating it specially and not passing it through. The benefit, however, is that users can relate the options more clearly to upstream documentation, and can use fields that you either didn't know about, or that didn't exist when the module was created.
