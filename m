From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql_18: init at 18beta1
Date: Tue, 01 Jul 2025 09:19:49 +0000
Message-ID: <411958.rc2176968967@nixpkgs.nixlore.dev>
In-Reply-To: <411958.rc2175403860@nixpkgs.nixlore.dev>
References: <411958@nixpkgs.nixlore.dev> <411958.rc2175403860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411958#discussion_r2176968967
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -620,6 +620,22 @@ in
> [...]
> +            "in beta"
> +          else if lib.hasInfix "rc" cfg.package.version then
> +            "a release candidate"
> +          else
> +            null;
> +      in
> +      lib.optional (unstableState != null) ''
> +        PostgreSQL ${cfg.package.psqlSchema} is currently ${unstableState},

[`e7b8563` (#411958)](https://github.com/NixOS/nixpkgs/pull/411958/commits/e7b8563c1ba9739e509bc3c7bc5f1cc315eca622)
