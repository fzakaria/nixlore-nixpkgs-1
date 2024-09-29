From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pagefind: 1.1.0 -> 1.1.1
Date: Sun, 29 Sep 2024 21:38:28 +0000
Message-ID: <344950.rc1780184818@nixpkgs.nixlore.dev>
In-Reply-To: <344950.rc1779476969@nixpkgs.nixlore.dev>
References: <344950@nixpkgs.nixlore.dev> <344950.rc1779476969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344950#discussion_r1780184818
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pagefind/default.nix b/pkgs/applications/misc/pagefind/default.nix
> @@ -88,13 +106,20 @@ rustPlatform.buildRustPackage rec {
> [...]
>    # based on "test-and-build" in https://github.com/CloudCannon/pagefind/blob/main/.github/workflows/release.yml
>    preBuild = ''
>      export HOME=$(mktemp -d)
>  
> +    # serve lindera-unidic on localhost
> +    mkdir .lindera-http-plz
> +    ln -s ${lindera-unidic-src} .lindera-http-plz/unidic-mecab-2.1.2.tar.gz
> +    httplz --port 34567 -- .lindera-http-plz/ &

It is safe within the linux sandbox, but not so much on darwin. i'll look at the PR
