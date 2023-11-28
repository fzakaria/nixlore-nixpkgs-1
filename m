From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: 1.38.0 -> 1.40.0
Date: Tue, 28 Nov 2023 15:40:03 +0000
Message-ID: <269658.rc1407978034@nixpkgs.nixlore.dev>
In-Reply-To: <269658.patch.207d3c40815c@nixpkgs.nixlore.dev>
References: <269658@nixpkgs.nixlore.dev> <269658.patch.207d3c40815c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269658#discussion_r1407978034
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playwright/default.nix b/pkgs/development/python-modules/playwright/default.nix
> @@ -16,15 +16,15 @@ in
>  buildPythonPackage rec {
>    pname = "playwright";
>    # run ./pkgs/development/python-modules/playwright/update.sh to update
> -  version = "1.38.0";
> +  version = "1.40.0";
>    format = "setuptools";

```suggestion
  pyproject = true;
```

and add `setuptools` into `nativeBuildInputs` instead. Enables the PEP517 build process, as opposed to running `python setup.py install`, which is deprecated.
