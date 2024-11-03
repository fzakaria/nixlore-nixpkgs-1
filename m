From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages.*Hook: support `__structuredAttrs = true` (the easier ones)
Date: Sun, 03 Nov 2024 16:26:45 +0000
Message-ID: <351734.rc1827017695@nixpkgs.nixlore.dev>
In-Reply-To: <351734.rc1826975639@nixpkgs.nixlore.dev>
References: <351734@nixpkgs.nixlore.dev> <351734.rc1826975639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351734#discussion_r1827017695
X-GitHub-Login: emilazy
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

Ironically non‐shell‐safe `$out` paths are way more hopelessly broken than doing it inside a package could ever be. But yeah, would be nice, but not blocking.
