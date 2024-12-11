From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: Add finalPackage attribute
Date: Wed, 11 Dec 2024 17:52:35 +0000
Message-ID: <364261.rc1880655815@nixpkgs.nixlore.dev>
In-Reply-To: <364261.patch.0bdb7a72b134@nixpkgs.nixlore.dev>
References: <364261@nixpkgs.nixlore.dev> <364261.patch.0bdb7a72b134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364261#discussion_r1880655815
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -113,6 +113,17 @@ in
> [...]
> +        readOnly = true;
> +        default = postgresql;
> +        defaultText = "with config.services.postgresql; package.withPackages extensions";
> +        description = ''
> +          The postgresql package that will effectively be used in the system.
> +          It consists of the base package with plugins applied to it.
> +        '';
> +      };

question (non-blocking)

3 out 4 existing `finalPackage` options have `visible = false;` set. It could just be a result of copy&paste - or it could have a meaning.

Should we do the same?
