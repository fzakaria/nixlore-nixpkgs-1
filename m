From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] froide: init at 0-unstable-2024-11-22
Date: Sun, 26 Oct 2025 19:45:59 +0000
Message-ID: <355835.rc2464053177@nixpkgs.nixlore.dev>
In-Reply-To: <355835.patch.b59765289c39@nixpkgs.nixlore.dev>
References: <355835@nixpkgs.nixlore.dev> <355835.patch.b59765289c39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355835#discussion_r2464053177
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/froide/package.nix b/pkgs/by-name/fr/froide/package.nix
> @@ -0,0 +1,174 @@
> [...]
> +    pnpm run build
> +  '';
> +
> +  postInstall = ''
> +    cp -r build manage.py $out/${python.sitePackages}/froide/
> +    makeWrapper $out/${python.sitePackages}/froide/manage.py $out/bin/froide \
> +      --prefix PYTHONPATH : "$PYTHONPATH" \
> +      --set GDAL_LIBRARY_PATH "${gdal}/lib/libgdal.so" \

Should this use
```suggestion
      --set GDAL_LIBRARY_PATH "${gdalMinimal}/lib/libgdal.so" \
```
just like postgis?
