From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: 1.38.0 -> 1.40.0
Date: Fri, 01 Dec 2023 04:51:32 +0000
Message-ID: <269658.rc1411600924@nixpkgs.nixlore.dev>
In-Reply-To: <269658.rc1411559711@nixpkgs.nixlore.dev>
References: <269658@nixpkgs.nixlore.dev> <269658.rc1411559711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269658#discussion_r1411600924
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playwright/default.nix b/pkgs/development/python-modules/playwright/default.nix
> @@ -46,10 +48,13 @@ buildPythonPackage rec {
> [...]
> -      --replace "wheel==0.38.1" "wheel>=0.37.1"
> +      --replace "setuptools-scm==8.0.4" "setuptools-scm" \
> +      --replace "wheel==0.41.2" "wheel"
> +
> +    substituteInPlace pyproject.toml \
> +      --replace 'requires = ["setuptools==68.2.2", "setuptools-scm==8.0.4", "wheel==0.41.2", "auditwheel==5.4.0"]' \
> +                'requires = ["setuptools", "setuptools-scm", "wheel", "auditwheel"]' \
> +      --replace 'version_file = "playwright/_repo_version.py"' ""

I see now, `setuptools_scm` 7.x doesn't support `version_file`. I wrote a cursed overlay that updates everything and it works for me now:
```nix
(final: prev: {
  python3 = prev.python3.override {
    packageOverrides = finalPkgs: prevPkgs: {
      playwright = (prevPkgs.playwright.override (prevArgs: {
        setuptools-scm = prevArgs.setuptools-scm.overridePythonAttrs (prevAttrs: {
          version = "8.0.4";
          src = prevPkgs.fetchPypi {
            pname = "setuptools-scm";
            version = "8.0.4";
            hash = "sha256-tfQ/9oAGaVlRk/0JiRVk7p0dfcsZbKtLJQbVOi4clcc=";
          };
        });
      })).overridePythonAttrs (prevAttrs: {
        postPatch = builtins.replaceStrings [ ''--replace 'version_file = "playwright/_repo_version.py"' ""'' ] [ "" ] prevAttrs.postPatch;
      });
    };
  };
})
```
It _seems_ like setuptools 8.x is fairly compatible with 7.x, so it might be possible to update it everywhere.
