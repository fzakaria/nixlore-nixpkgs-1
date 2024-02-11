From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kerberos_server: use krb format generator, plus misc cleanup
Date: Sun, 11 Feb 2024 14:50:01 +0000
Message-ID: <287611.rc1485608949@nixpkgs.nixlore.dev>
In-Reply-To: <287611.patch.195d155a1c43@nixpkgs.nixlore.dev>
References: <287611@nixpkgs.nixlore.dev> <287611.patch.195d155a1c43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287611#discussion_r1485608949
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/kerberos/default.nix b/nixos/modules/services/system/kerberos/default.nix
> @@ -1,75 +1,96 @@
> [...]
> +              type = types.str;
> +              default = "*";
> +              description = lib.mdDoc "The principals that 'access' applies to.";
> +            };
> +          };
> +        };
> +
> +        realm = { name, ... }: {

```suggestion
        realm = types.submodule ({ name, ... }: {
```

And this as well
