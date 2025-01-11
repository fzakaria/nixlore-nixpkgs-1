From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gokapi: init at 1.9.6
Date: Sat, 11 Jan 2025 14:28:32 +0000
Message-ID: <372911.rc1912059104@nixpkgs.nixlore.dev>
In-Reply-To: <372911.patch.46666bba62ba@nixpkgs.nixlore.dev>
References: <372911@nixpkgs.nixlore.dev> <372911.patch.46666bba62ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372911#discussion_r1912059104
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/gokapi.nix b/nixos/modules/services/networking/gokapi.nix
> @@ -0,0 +1,136 @@
> [...]
> +                  fi
> +                '';
> +              }
> +            );
> +          in
> +          lib.strings.concatStringsSep " " [
> +            "${updateScript}"
> +            (if cfg.mutableSettings then "true" else "false")

```suggestion
            (lib.boolToString cfg.mutableSettings)
```
