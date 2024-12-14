From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pot: 0.9.4 -> 0.9.5
Date: Sat, 14 Dec 2024 00:21:08 +0000
Message-ID: <357577.rc1884672984@nixpkgs.nixlore.dev>
In-Reply-To: <357577.patch.a96246bf59ec@nixpkgs.nixlore.dev>
References: <357577@nixpkgs.nixlore.dev> <357577.patch.a96246bf59ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357577#discussion_r1884672984
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pot/default.nix b/pkgs/development/python-modules/pot/default.nix
> @@ -30,9 +33,11 @@ buildPythonPackage rec {
>      owner = "PythonOT";
>      repo = "POT";
>      rev = "refs/tags/${version}";
> -    hash = "sha256-Yx9hjniXebn7ZZeqou0JEsn2Yf9hyJSu/acDlM4kCCI=";
> +    hash = "sha256-sEK3uhZtjVJGEN1Gs8N0AMtiEOo9Kpn/zOSWUfGc/qE=";
>    };
>  
> +  patches = lib.optionals isNumpy_1 ./disable_legacy_numpy_printoptions_for_numpy_1.x.patch;

Can we write the patch in a way that it doesn't need to be conditional?
