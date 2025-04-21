From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.xnd: cleanup, fix
Date: Mon, 21 Apr 2025 23:12:49 +0000
Message-ID: <400567.c2819681324@nixpkgs.nixlore.dev>
In-Reply-To: <400567@nixpkgs.nixlore.dev>
References: <400567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400567#issuecomment-2819681324
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

d

> ```diff
> diff --git a/pkgs/development/python-modules/xnd/default.nix b/pkgs/development/python-modules/xnd/default.nix
> index d8580eeb4396..a7f57b44b3c0 100644
> --- a/pkgs/development/python-modules/xnd/default.nix
> +++ b/pkgs/development/python-modules/xnd/default.nix
> @@ -7,6 +7,7 @@
>    ndtypes,
>    libndtypes,
>    python,
> +  pythonAtLeast,
>  }:
>  
>  buildPythonPackage {
> @@ -20,18 +21,23 @@ buildPythonPackage {
>  
>    buildInputs = [ libndtypes ];
>  
> -  postPatch = ''
> -    substituteInPlace setup.py \
> -      --replace-fail \
> -        'include_dirs = ["libxnd", "ndtypes/python/ndtypes"] + INCLUDES' \
> -        'include_dirs = ["${libndtypes}/include", "${ndtypes}/include", "${libxnd}/include"]' \
> -      --replace-fail \
> -        'library_dirs = ["libxnd", "ndtypes/libndtypes"] + LIBS' \
> -        'library_dirs = ["${libndtypes}/lib", "${libxnd}/lib"]' \
> -      --replace-fail \
> -        'runtime_library_dirs = ["$ORIGIN"]' \
> -        'runtime_library_dirs = ["${libndtypes}/lib", "${libxnd}/lib"]'
> -  '';
> +  postPatch =
> +    ''
> +      substituteInPlace setup.py \
> +        --replace-fail \
> +          'include_dirs = ["libxnd", "ndtypes/python/ndtypes"] + INCLUDES' \
> +          'include_dirs = ["${libndtypes}/include", "${ndtypes}/include", "${libxnd}/include"]' \
> +        --replace-fail \
> +          'library_dirs = ["libxnd", "ndtypes/libndtypes"] + LIBS' \
> +          'library_dirs = ["${libndtypes}/lib", "${libxnd}/lib"]' \
> +        --replace-fail \
> +          'runtime_library_dirs = ["$ORIGIN"]' \
> +          'runtime_library_dirs = ["${libndtypes}/lib", "${libxnd}/lib"]'
> +    ''
> +    + lib.optionalString (pythonAtLeast "3.12") ''
> +      substituteInPlace python/xnd/util.h \
> +        --replace-fail '->ob_digit[i]' '->long_value.ob_digit[i]'
> +    '';
>  
>    postInstall =
>      ''
> @@ -52,9 +58,4 @@ buildPythonPackage {
>  
>      runHook postCheck
>    '';
> -
> -  meta = libxnd.meta // {
> -    #  error: ‘PyLongObject’ {aka ‘struct _longobject’} has no member named ‘ob_digit’
> -    broken = true;
> -  };
>  }
> ```

Nice! It works!
