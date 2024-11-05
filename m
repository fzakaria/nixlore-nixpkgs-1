From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyton312Packages.arelle: 18.3 -> 2.30.25, unbreak, refactor
Date: Tue, 05 Nov 2024 11:36:13 +0000
Message-ID: <337284.rc1829200784@nixpkgs.nixlore.dev>
In-Reply-To: <337284.patch.43d0f16226c8@nixpkgs.nixlore.dev>
References: <337284@nixpkgs.nixlore.dev> <337284.patch.43d0f16226c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337284#discussion_r1829200784
X-GitHub-Login: natsukium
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

Can we use `sphinxHook`?
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-sphinxhook-using-sphinxhook
