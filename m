From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] firefly-iii-data-importer: create nixos module for the data importer
Date: Fri, 02 Aug 2024 03:17:42 +0000
Message-ID: <331524.rc1701146231@nixpkgs.nixlore.dev>
In-Reply-To: <331524.patch.bbba240fbe00@nixpkgs.nixlore.dev>
References: <331524@nixpkgs.nixlore.dev> <331524.patch.bbba240fbe00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331524#discussion_r1701146231
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firefly-iii-data-importer/package.nix b/pkgs/by-name/fi/firefly-iii-data-importer/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    sed -i "s/app()->storagePath/env('FF3_DATA_IMPORTER_STORAGE') . '\/' . \$path; #/g" \
> +      vendor/laravel/framework/src/Illuminate/Foundation/helpers.php
> +  '';
> +
> +  installPhase = ''
> +    cp -r . $out
> +  '';
> +}

You should add a meta section in the package as well. Again, refer to the firefly-iii package.
