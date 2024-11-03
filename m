From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages.*Hook: support `__structuredAttrs = true` (the easier ones)
Date: Sun, 03 Nov 2024 12:51:29 +0000
Message-ID: <351734.rc1826975639@nixpkgs.nixlore.dev>
In-Reply-To: <351734.patch.65293f424779@nixpkgs.nixlore.dev>
References: <351734@nixpkgs.nixlore.dev> <351734.patch.65293f424779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351734#discussion_r1826975639
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/python-remove-tests-dir-hook.sh b/pkgs/development/interpreters/python/hooks/python-remove-tests-dir-hook.sh
> @@ -1,11 +1,14 @@
> [...]
>  pythonRemoveTestsDir() {
>      echo "Executing pythonRemoveTestsDir"
>  
> -    rm -rf $out/@pythonSitePackages@/tests
> -    rm -rf $out/@pythonSitePackages@/test
> +    # shellcheck disable=SC2154
> +    rm -rf "$out"/@pythonSitePackages@/tests
> +    rm -rf "$out"/@pythonSitePackages@/test

nit, not blocking:

```suggestion
    # shellcheck disable=SC2154
    rm -rf "$out/@pythonSitePackages@/tests"
    rm -rf "$out/@pythonSitePackages@/test"
```

Since we don't exactly know the replacement value for pythonSitePackages when reading this, it seems better to just quote the full thing.
