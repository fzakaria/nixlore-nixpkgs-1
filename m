From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pandoc-latex-environment: init at 1.1.6.4
Date: Fri, 26 Jul 2024 11:27:53 +0000
Message-ID: <326672.rc1692929276@nixpkgs.nixlore.dev>
In-Reply-To: <326672.rc1676579257@nixpkgs.nixlore.dev>
References: <326672@nixpkgs.nixlore.dev> <326672.rc1676579257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326672#discussion_r1692929276
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/panflute/default.nix b/pkgs/development/python-modules/panflute/default.nix
> @@ -26,6 +27,11 @@ buildPythonPackage rec {
>  
>    pythonImportsCheck = [ "panflute" ];
>  
> +  postPatch = ''
> +    substituteInPlace panflute/tools.py \
> +      --replace-fail "PANDOC_PATH = None" "PANDOC_PATH = '${pandoc}/bin/pandoc'"
> +  '';
> +

Just add `pandoc` to `nativeCheckInputs`.
