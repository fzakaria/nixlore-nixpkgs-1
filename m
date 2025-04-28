From: "scd31" <scd31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chasemapper: init at 1.5.3
Date: Mon, 28 Apr 2025 16:30:07 +0000
Message-ID: <400088.rc2064053948@nixpkgs.nixlore.dev>
In-Reply-To: <400088.rc2063622639@nixpkgs.nixlore.dev>
References: <400088@nixpkgs.nixlore.dev> <400088.rc2063622639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400088#discussion_r2064053948
X-GitHub-Login: scd31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cusfpredict/default.nix b/pkgs/development/python-modules/cusfpredict/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  pytestCheckHook,
> +  pythonAtLeast,
> +  pythonOlder,
> +}:
> +buildPythonPackage rec {
> +  pname = "cusfpredict";
> +  version = "0.2.1";
> +  format = "setuptools";

I must admit I'm having a bad time with this. I had to do a patch to get poetry to work:

```
  postPatch = ''
    substituteInPlace pyproject.toml \
      --replace-fail poetry.masonry.api poetry.core.masonry.api \
      --replace-fail "poetry>=" "poetry-core>="
  '';
```

Now it's failing with the following:

```
 > Checking runtime dependencies for cusfpredict-0.2.1-py3-none-any.whl
       >   - cfgrib not installed
       >   - fastkml not installed
       >   - numpy not installed
       >   - python-dateutil not installed
       >   - pytz not installed
       >   - requests not installed
       >   - shapely not installed
       >   - xarray not installed
```

Do I really need to add `cfgrib` (and possibly others) to nixpkgs to get back to the place we were in before?
