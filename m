From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia.withPackages: fix compatibility with new git security features
Date: Fri, 31 May 2024 13:57:16 +0000
Message-ID: <316084.rc1622463491@nixpkgs.nixlore.dev>
In-Reply-To: <316084.rc1622329644@nixpkgs.nixlore.dev>
References: <316084@nixpkgs.nixlore.dev> <316084.rc1622329644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316084#discussion_r1622463491
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/julia-modules/depot.nix b/pkgs/development/julia-modules/depot.nix
> @@ -52,7 +52,10 @@ runCommand "julia-depot" {
>    # for finding the extra packages we need to add
>    python ${./python}/find_package_implications.py "${closureYaml}" '${lib.generators.toJSON {} packageImplications}' extra_package_names.txt
>  
> -  # git config --global --add safe.directory '/nix'
> +  # Work around new git security features added in git 2.44.1
> +  # See https://github.com/NixOS/nixpkgs/issues/315890
> +  git config --global --add safe.directory '*'

It doesn't appear that the `safe.directory` option supports parent directories or wildcards outside of the single `*`. I tried the following strings:

```
'${config.nix.storeDir or builtins.storeDir}'
'${config.nix.storeDir or builtins.storeDir}/*'
'${config.nix.storeDir or builtins.storeDir}/**/*'
```
