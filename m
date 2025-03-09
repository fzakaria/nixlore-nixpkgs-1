From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-pgrx: fix cross compilation
Date: Sun, 09 Mar 2025 11:55:44 +0000
Message-ID: <387806.rc1986303380@nixpkgs.nixlore.dev>
In-Reply-To: <387806.patch.d26afc7e9f4b@nixpkgs.nixlore.dev>
References: <387806@nixpkgs.nixlore.dev> <387806.patch.d26afc7e9f4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387806#discussion_r1986303380
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix b/pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix
> @@ -83,31 +83,40 @@ let
> [...]
> +      EOF
> +
> +      # This is primarily for Mac or other Nix systems that don't use the nixbld user.
> +      export USER="$(whoami)"
> +      pg_ctl start
> +      createuser --superuser --createdb "$USER" || true
> +      pg_ctl stop
> +    '';

The fact that all of this can be left out for a successful build indicates that it's not needed for `buildPhase`.

So maybe we should just put those pieces into `preCheck` directly - and then trigger the whole checkPhase based on cross/canExecute.
