From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Wed, 03 Jan 2024 13:27:38 +0000
Message-ID: <278454.rc1440452496@nixpkgs.nixlore.dev>
In-Reply-To: <278454.r1801983666@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev> <278454.r1801983666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#discussion_r1440452496
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/mealie/default.nix b/pkgs/servers/web-apps/mealie/default.nix
> @@ -0,0 +1,123 @@
> [...]
> +    (alembic.overrideAttrs (old: {
> +      src = fetchFromGitHub {
> +        owner = "sqlalchemy";
> +        repo = "alembic";
> +        rev = "rel_1_11_3";
> +        sha256 = "sha256-AmkLfrmTu5KLILDBVqLo6on7xtT8hSSnxnNym6dzEq4=";
> +      };
> +    }))

Unless it's a breaking change for other packages, you should update the `alembic` instead (in a different commit, prior to this one).

If it would otherwise work with the version of `alembic` currently packaged (i.e: it's just failing because the lock file is too restrictive in its version requirements), just use [`pythonRelaxDepsHook`](https://nixos.org/manual/nixpkgs/unstable/#using-pythonrelaxdepshook).
