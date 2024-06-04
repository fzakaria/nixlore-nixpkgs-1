From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kerberos_server: use krb format generator, plus misc cleanup
Date: Tue, 04 Jun 2024 09:00:01 +0000
Message-ID: <287611.rc1625636906@nixpkgs.nixlore.dev>
In-Reply-To: <287611.rc1623214366@nixpkgs.nixlore.dev>
References: <287611@nixpkgs.nixlore.dev> <287611.rc1623214366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287611#discussion_r1625636906
X-GitHub-Login: roberth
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

I'd have to look up the details of how it returns submodules tbh.
It'd be preferable to make explicit what you're doing, and return multiple types from your format implementation in `krb5-conf-format.nix`, or create multiple formats. That way it's also easier to find out what's going on for  contributors, because they'll have an identifier to look for.
