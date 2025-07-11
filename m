From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rimsort: init at 1.0.30
Date: Fri, 11 Jul 2025 16:15:06 +0000
Message-ID: <418507.rc2201162246@nixpkgs.nixlore.dev>
In-Reply-To: <418507.patch.ff90ff193ef0@nixpkgs.nixlore.dev>
References: <418507@nixpkgs.nixlore.dev> <418507.patch.ff90ff193ef0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418507#discussion_r2201162246
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rimsort/package.nix b/pkgs/by-name/ri/rimsort/package.nix
> @@ -0,0 +1,182 @@
> [...]
> +    export HOME=$(mktemp -d) # Some tests require a writable directory
> +    pytest \
> +      --doctest-modules \
> +      --cov=app \
> +      --ignore=tests/models/metadata/test_metadata_factory.py # Requires network
> +
> +    runHook postCheck
> +  '';

```suggestion
  preCheck = ''
    export QT_DEBUG_PLUGINS=1
    export QT_QPA_PLATFORM=offscreen
    export HOME=$(mktemp -d) # Some tests require a writable directory
  '';
  
  disabledTestPaths = [
    # requires network
    "tests/models/metadata/test_metadata_factory.py"
  ];

  pytestFlags = [ "--doctest-modules" ];
```

That is required to use the pytestCheckHook helper which we generally want to do.

We don't really want to collect coverage as that often disable multi threading and we don't do anything with that anyway. The pytest-cov-stub just provides all flags and makes sure we do not need to edit any potential pytest.ini.

For the disable tests we should use the helper.
