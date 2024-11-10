From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages: don't depend on setup hooks' bash eval
Date: Sun, 10 Nov 2024 09:38:27 +0000
Message-ID: <352976.rc1835640563@nixpkgs.nixlore.dev>
In-Reply-To: <352976.patch.6af5508cbc48@nixpkgs.nixlore.dev>
References: <352976@nixpkgs.nixlore.dev> <352976.patch.6af5508cbc48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352976#discussion_r1835640563
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numcodecs/default.nix b/pkgs/development/python-modules/numcodecs/default.nix
> @@ -58,7 +58,8 @@ buildPythonPackage rec {
>    ];
>  
>    # https://github.com/NixOS/nixpkgs/issues/255262
> -  pytestFlagsArray = [ "$out/${python.sitePackages}/numcodecs" ];
> +  preCheck = "pushd $out";
> +  postCheck = "popd";

Can be further simplified to `cd $out`.
