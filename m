From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pagefind: 1.1.0 -> 1.1.1
Date: Sat, 28 Sep 2024 12:29:29 +0000
Message-ID: <344950.rc1779476969@nixpkgs.nixlore.dev>
In-Reply-To: <344950.patch.0a35428c2ee6@nixpkgs.nixlore.dev>
References: <344950@nixpkgs.nixlore.dev> <344950.patch.0a35428c2ee6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344950#discussion_r1779476969
X-GitHub-Login: phanirithvij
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

Does it make sense to hardcode 34567? can we use a port assigned by the os? i.e. 0
Then serve the file using httplz in postPatch before substituing the url?

sent a pr, https://github.com/pbsds/nixpkgs/pull/1
