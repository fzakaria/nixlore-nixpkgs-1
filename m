From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surrealist: 1.11.7 -> 2.0.6
Date: Sat, 11 May 2024 15:54:55 +0000
Message-ID: <307031.rc1597469612@nixpkgs.nixlore.dev>
In-Reply-To: <307031.patch.dcd747d9776b@nixpkgs.nixlore.dev>
References: <307031@nixpkgs.nixlore.dev> <307031.patch.dcd747d9776b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307031#discussion_r1597469612
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surrealist/package.nix b/pkgs/by-name/su/surrealist/package.nix
> @@ -35,123 +34,91 @@ let
> [...]
> +      runHook preInstall
> +
>        export HOME=$(mktemp -d)
>        pnpm config set store-dir $out
> -      # use --ignore-script and --no-optional to avoid downloading binaries
> -      # use --frozen-lockfile to avoid checking git deps
> -      pnpm install --frozen-lockfile --no-optional --ignore-script
> +      pnpm install --frozen-lockfile --ignore-script

```suggestion
      # Some packages produce platform dependent outputs. We do not want to cache those in the global store
      pnpm config set side-effects-cache false
      # --force allows us to fetch all dependencies including ones that aren't meant for our host platform
      pnpm install --frozen-lockfile --ignore-script --force
```
this should remove the need for architecture specific outputHashes. see #290715
