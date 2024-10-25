From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dirsearch: init at 0.4.3
Date: Fri, 25 Oct 2024 12:02:49 +0000
Message-ID: <350550.rc1816554443@nixpkgs.nixlore.dev>
In-Reply-To: <350550.rc1816469905@nixpkgs.nixlore.dev>
References: <350550@nixpkgs.nixlore.dev> <350550.rc1816469905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350550#discussion_r1816554443
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dirsearch/default.nix b/pkgs/development/python-modules/dirsearch/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +    markupsafe
> +    pyopenssl
> +    pyparsing
> +    pysocks
> +    pyspnego
> +    requests
> +    requests-ntlm
> +    setuptools

moving `setuptools` to `build-system` makes `dirsearch` error with this message:
```
Traceback (most recent call last):
  File "/nix/store/i9hhlzdvhcdw6kyngl82amy5l1nx2m6w-python3.12-dirsearch-0.4.3/bin/.dirsearch-wrapped", line 6, in <module>
    from dirsearch.dirsearch import main
  File "/nix/store/i9hhlzdvhcdw6kyngl82amy5l1nx2m6w-python3.12-dirsearch-0.4.3/lib/python3.12/site-packages/dirsearch/dirsearch.py", line 23, in <module>
    from pkg_resources import DistributionNotFound, VersionConflict
ModuleNotFoundError: No module named 'pkg_resources'
```
[according to stackoverflow](https://stackoverflow.com/questions/7446187/no-module-named-pkg-resources) `pkg_resources` is part of `setuptools`
