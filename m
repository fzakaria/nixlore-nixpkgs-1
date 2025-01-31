From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.pypdfium2: pin to git revision
Date: Fri, 31 Jan 2025 04:13:33 +0000
Message-ID: <378177.rc1936654249@nixpkgs.nixlore.dev>
In-Reply-To: <378177.patch.c04e1db9dcf2@nixpkgs.nixlore.dev>
References: <378177@nixpkgs.nixlore.dev> <378177.patch.c04e1db9dcf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378177#discussion_r1936654249
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypdfium2/default.nix b/pkgs/development/python-modules/pypdfium2/default.nix
> @@ -84,8 +85,8 @@ buildPythonPackage rec {
>      in
>      ''
>        # Preseed the headers and version file
> -      mkdir -p ${headersDir}
> -      tar -xf ${headers} -C ${headersDir}
> +      mkdir -p ${bindingsDir}
> +      cp -r ${headers}/public ${headersDir}

If we only need that subdir we can use a sparse checkout.
