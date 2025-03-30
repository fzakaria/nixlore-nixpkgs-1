From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell-generic-builder: fix bug when buildTarget does not depend on library
Date: Sun, 30 Mar 2025 19:38:02 +0000
Message-ID: <392228.rc2020236436@nixpkgs.nixlore.dev>
In-Reply-To: <392228.rc2008972593@nixpkgs.nixlore.dev>
References: <392228@nixpkgs.nixlore.dev> <392228.rc2008972593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392228#discussion_r2020236436
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -653,7 +664,9 @@ stdenv.mkDerivation ({
>        mkdir -p "$packageConfDir"
>        ${setupCommand} register --gen-pkg-config=$packageConfFile
>        if [ -d "$packageConfFile" ]; then
> -        mv "$packageConfFile/"* "$packageConfDir"
> +        for file in "$packageConfFile/"*; do
> +          mv "$file" "$packageConfDir"
> +        done

This comment deserves to be in-code, I guess.

Do we really need to loop and mv each file separately, though?

We could also just do something like:

```
# Glob expansion can fail, when $packageConfFile is an empty directory.
mv "$packageConfFile/"* "$packageConfDir" || true
```

Although, I am missing **why** the directory can be empty? Is this a separate bug fix?
