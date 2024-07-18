From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix Python venv creation
Date: Thu, 18 Jul 2024 09:47:12 +0000
Message-ID: <326094.rc1682547356@nixpkgs.nixlore.dev>
In-Reply-To: <326094.patch.2472acfa2b23@nixpkgs.nixlore.dev>
References: <326094@nixpkgs.nixlore.dev> <326094.patch.2472acfa2b23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326094#discussion_r1682547356
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -566,8 +566,7 @@ in with passthru; stdenv.mkDerivation (finalAttrs: {
>      # Strip tests
>      rm -R $out/lib/python*/test $out/lib/python*/**/test{,s}
>      '' + optionalString includeSiteCustomize ''
> -    # Include a sitecustomize.py file
> -    cp ${../sitecustomize.py} $out/${sitePackages}/sitecustomize.py
> +

There's an empty string left here, I think that's not needed?
