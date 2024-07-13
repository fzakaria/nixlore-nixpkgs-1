From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pandoc-latex-environment: init at 1.1.6.4
Date: Sat, 13 Jul 2024 00:41:29 +0000
Message-ID: <326672.rc1676584795@nixpkgs.nixlore.dev>
In-Reply-To: <326672.rc1676579257@nixpkgs.nixlore.dev>
References: <326672@nixpkgs.nixlore.dev> <326672.rc1676579257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326672#discussion_r1676584795
X-GitHub-Login: Sigmanificient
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

should i use 
```nix
  preCheck = ''
    export PATH="$PATH:${pandoc}/bin"
  '';
```
in `pandoc-latex-environment` instead?
