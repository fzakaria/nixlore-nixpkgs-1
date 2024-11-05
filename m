From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyton312Packages.arelle: 18.3 -> 2.30.25, unbreak, refactor
Date: Tue, 05 Nov 2024 12:45:44 +0000
Message-ID: <337284.rc1829292490@nixpkgs.nixlore.dev>
In-Reply-To: <337284.rc1829200784@nixpkgs.nixlore.dev>
References: <337284@nixpkgs.nixlore.dev> <337284.rc1829200784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337284#discussion_r1829292490
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/arelle/default.nix b/pkgs/development/python-modules/arelle/default.nix
> @@ -1,87 +1,161 @@
> [...]
>    postBuild = ''
> -    (cd apidocs && make html && cp -r _build $doc)
> +    pushd docs
> +    make html
> +    mkdir -p $doc/share/doc/arelle
> +    cp -r _build/* $doc/share/doc/arelle
> +    popd
>    '';

Ah, you're right, this is much easier. :)
