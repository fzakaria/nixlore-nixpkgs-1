From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.textual: 1.0.0 -> 2.1.2
Date: Wed, 12 Mar 2025 17:22:19 +0000
Message-ID: <382551.rc1991963275@nixpkgs.nixlore.dev>
In-Reply-To: <382551.rc1991904053@nixpkgs.nixlore.dev>
References: <382551@nixpkgs.nixlore.dev> <382551.rc1991904053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382551#discussion_r1991963275
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-textual-snapshot/default.nix b/pkgs/development/python-modules/pytest-textual-snapshot/default.nix
> @@ -45,11 +52,15 @@ buildPythonPackage rec {
>  
>    pythonImportsCheck = [ "pytest_textual_snapshot" ];
>  
> -  meta = with lib; {
> +  postInstall = ''
> +    cp -r resources $out/${python.sitePackages}/

Ok, I hvae put it in `$out/share/` instead, and patched the python script.
