From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astro-language-server: init at 2.10.0
Date: Wed, 08 May 2024 06:55:42 +0000
Message-ID: <309100.rc1593486063@nixpkgs.nixlore.dev>
In-Reply-To: <309100.patch.21c7157f9092@nixpkgs.nixlore.dev>
References: <309100@nixpkgs.nixlore.dev> <309100.patch.21c7157f9092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309100#discussion_r1593486063
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/astro-language-server/package.nix b/pkgs/by-name/as/astro-language-server/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +
> +    # https://github.com/NixOS/nixpkgs/blob/de80f1eeac3152c5bbfb1f8891b6414d526bfc54/pkgs/by-name/po/pot/package.nix#L54
> +    installPhase = ''
> +      export HOME=$(mktemp -d)
> +      pnpm config set store-dir $out
> +      # use --ignore-script and --no-optional to avoid downloading binaries
> +      # use --frozen-lockfile to avoid checking git deps
> +      pnpm install --frozen-lockfile --no-optional --ignore-script

```suggestion
      pnpm install --frozen-lockfile --no-optional --ignore-script --force
```
this is the result of the hash mismatch. without `--force`, pnpm will only install dependencies for the current architecture. we might want to extract from https://github.com/NixOS/nixpkgs/pull/290715 or `vesktop` instead
