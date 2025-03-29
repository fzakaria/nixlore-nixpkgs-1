From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgrest: init module
Date: Sat, 29 Mar 2025 11:01:48 +0000
Message-ID: <394041.rc2019774855@nixpkgs.nixlore.dev>
In-Reply-To: <394041.rc2019374710@nixpkgs.nixlore.dev>
References: <394041@nixpkgs.nixlore.dev> <394041.rc2019374710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394041#discussion_r2019774855
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgrest.nix b/nixos/modules/services/databases/postgrest.nix
> @@ -0,0 +1,258 @@
> [...]
> +        ''
> +        + lib.optionalString (cfg.jwtSecretFile != null) ''
> +          export PGRST_JWT_SECRET="@$CREDENTIALS_DIRECTORY/jwt_secret"
> +        ''
> +        + ''
> +          exec ${lib.getExe pkgs.postgrest} ${configFile}
> +        '';
> +    };

I use sops-nix and I can do something like

```
{
  sops.secrets.pgpass = {};
  sops.templates.foobar.pgpassfile = ''
    foo:bar:baz:foobar:${config.sops.placeholder.pgpass}
  '';
}
```

and I'd like to see something like this in nixpgks actually, but that's a different issue. So, personally, I wouldn't mind that actually.
