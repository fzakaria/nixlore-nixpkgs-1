From: "heisfer" <heisfer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hunspellDicts.ro-ro: init at 3.3.10
Date: Wed, 29 May 2024 22:27:36 +0000
Message-ID: <313374.rc1619538983@nixpkgs.nixlore.dev>
In-Reply-To: <313374.patch.923ea8730c50@nixpkgs.nixlore.dev>
References: <313374@nixpkgs.nixlore.dev> <313374.patch.923ea8730c50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313374#discussion_r1619538983
X-GitHub-Login: heisfer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hunspell/dictionaries.nix b/pkgs/development/libraries/hunspell/dictionaries.nix
> @@ -967,4 +967,33 @@ rec {
> [...]
> +    };
> +
> +    nativeBuildInputs = [ unzip ];
> +    unpackCmd = ''
> +      unzip $src ${dictFileName}.aff ${dictFileName}.dic ${readmeFile} -d ${dictFileName}
> +    '';
> +
> +    meta = with lib; {

Remove `with lib` it's antipattern. https://github.com/NixOS/nixpkgs/issues/208242
You also use with lib.licenses below so it make it even more redundant.
