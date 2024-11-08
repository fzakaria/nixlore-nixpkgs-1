From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] litecli: 1.11.0 -> 1.12.3
Date: Fri, 08 Nov 2024 19:52:58 +0000
Message-ID: <354267.rc1834993845@nixpkgs.nixlore.dev>
In-Reply-To: <354267.rc1834993359@nixpkgs.nixlore.dev>
References: <354267@nixpkgs.nixlore.dev> <354267.rc1834993359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354267#discussion_r1834993845
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/litecli/package.nix b/pkgs/by-name/li/litecli/package.nix
> @@ -21,8 +24,9 @@ python3Packages.buildPythonApplication rec {
>      sqlparse
>    ];
>  
> -  nativeCheckInputs = with python3Packages; [
> +  build-system = with python3Packages; [

`setuptools` should be in `build-system`, while the rest is still `nativeCheckInputs`
