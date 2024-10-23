From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: move to buildPythonPackage
Date: Wed, 23 Oct 2024 15:24:32 +0000
Message-ID: <350654.rc1813032063@nixpkgs.nixlore.dev>
In-Reply-To: <350654.patch.6f3c4aabc11b@nixpkgs.nixlore.dev>
References: <350654@nixpkgs.nixlore.dev> <350654.patch.6f3c4aabc11b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350654#discussion_r1813032063
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/ruff/package.nix b/pkgs/by-name/ru/ruff/package.nix
> @@ -22,26 +24,49 @@ rustPlatform.buildRustPackage rec {
> [...]
> -  cargoLock = {
> +  postPatch = ''
> +    # Do not rely on path lookup at runtime to find the ruff binary
> +    substituteInPlace python/ruff/__main__.py \
> +      --replace-fail \
> +        'ruff_exe = "ruff" + sysconfig.get_config_var("EXE")' \
> +        'return "${placeholder "$out"}/bin/ruff"'
> +  '';

```suggestion
  # Do not rely on path lookup at runtime to find the ruff binary
  postPatch = ''    
    substituteInPlace python/ruff/__main__.py \
      --replace-fail \
        'ruff_exe = "ruff" + sysconfig.get_config_var("EXE")' \
        'return "${placeholder "$out"}/bin/ruff"'
  '';
```

Please, move the comment out of the string.
