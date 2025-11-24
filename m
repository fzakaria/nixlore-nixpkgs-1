From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundlerApp: compress man pages
Date: Mon, 24 Nov 2025 13:46:03 +0000
Message-ID: <419503.rc2556351097@nixpkgs.nixlore.dev>
In-Reply-To: <419503.patch.a7275f393ec3@nixpkgs.nixlore.dev>
References: <419503@nixpkgs.nixlore.dev> <419503.patch.a7275f393ec3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419503#discussion_r2556351097
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/bundler-app/default.nix b/pkgs/development/ruby-modules/bundler-app/default.nix
> @@ -100,5 +100,6 @@ runCommand basicEnv.name cmdArgs ''
>          lib.optionalString (basicEnv.gemType == "git" || basicEnv.gemType == "url") "bundler/"
>        }gems/${basicEnv.name} \( -wholename "*/man/*.$section" -o -wholename "*/man/man$section/*.$section" \) -print -execdir mkdir -p $mandir \; -execdir cp '{}' $mandir \;
>      done
> +    compressManPages $out

I imagine that very often ruby gem based package in Nixpkgs don't use multiple outputs, but perhaps in anycase it'd be slightly more correct to use:

```suggestion
    compressManPages "''${!outputMan}"
```
