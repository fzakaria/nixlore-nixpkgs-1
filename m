From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] py-wacz: init at 0.5.0
Date: Wed, 02 Jul 2025 23:12:36 +0000
Message-ID: <420437.rc2181129283@nixpkgs.nixlore.dev>
In-Reply-To: <420437.patch.21200da9439d@nixpkgs.nixlore.dev>
References: <420437@nixpkgs.nixlore.dev> <420437.patch.21200da9439d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420437#discussion_r2181129283
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ezodf/default.nix b/pkgs/development/python-modules/ezodf/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  lxml,
> +  unittestCheckHook,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "ezodf";
> +  version = "0.3.2";
> +  format = "setuptools";

I changed this from `pyproject = true;` in the last round of review, but now looking at [the manual](https://nixos.org/manual/nixpkgs/stable/#buildpythonpackage-parameters) it appears that I might have misunderstood the intention:

> `pyproject`: Whether the pyproject format should be used. As all other formats are deprecated, you are recommended to set this to true. When you do so, `pypaBuildHook` will be used, and you can add the required build dependencies from `build-system.requires` to build-system. Note that the pyproject format falls back to using `setuptools`, so you can use `pyproject = true` even if the package only has a `setup.py`. When set to `false`, you can use the existing [hooks](https://nixos.org/manual/nixpkgs/stable/#setup-hooks) or provide your own logic to build the package. This can be useful for packages that don’t support the pyproject format. When unset, the legacy `setuptools` hooks are used for backwards compatibility.

Should I change all of them back to `pyproject = true;`?
