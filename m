From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added postgres user password option
Date: Sun, 17 Dec 2023 08:31:34 +0000
Message-ID: <274837.rc1429069009@nixpkgs.nixlore.dev>
In-Reply-To: <274837.patch.70b5a8725cc5@nixpkgs.nixlore.dev>
References: <274837@nixpkgs.nixlore.dev> <274837.patch.70b5a8725cc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274837#discussion_r1429069009
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -161,6 +161,12 @@ in
>                '';
>              };
>  
> +            ensurePasswordFile = mkOption {
> +              type = lib.types.nullOr lib.types.str;
> +              description = lib.mdDoc "Password of the user to ensure.";

```suggestion
              type = types.nullOr types.path;
              description = ''
                Path to a file containing the password of the user.
              '';
```
