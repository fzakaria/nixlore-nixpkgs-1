From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kerberos_server: use krb format generator, plus misc cleanup
Date: Tue, 04 Jun 2024 09:44:28 +0000
Message-ID: <287611.rc1625699126@nixpkgs.nixlore.dev>
In-Reply-To: <287611.rc1623214366@nixpkgs.nixlore.dev>
References: <287611@nixpkgs.nixlore.dev> <287611.rc1623214366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287611#discussion_r1625699126
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/kerberos/default.nix b/nixos/modules/services/system/kerberos/default.nix
> @@ -1,75 +1,101 @@
> [...]
> +            realms = mkOption {
> +              type = types.attrsOf realm;
> +              description = ''
> +                The realm(s) to serve keys for.
> +              '';
> +            };
> +          };
> +        }]);

Yeah, I think it would make sense to have an extra format type for the kdc-specific options in the format file. Either as a separate attribute, or with a forKdc=true argument in the currently empty set when importing the format options type. The former might be more discoverable.
