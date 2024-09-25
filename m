From: "mjoerg" <mjoerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.autobahn: 23.6.2 -> 24.4.2
Date: Wed, 25 Sep 2024 11:45:53 +0000
Message-ID: <344348.rc1775076937@nixpkgs.nixlore.dev>
In-Reply-To: <344348.patch.49ab8d1bc4fe@nixpkgs.nixlore.dev>
References: <344348@nixpkgs.nixlore.dev> <344348.patch.49ab8d1bc4fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344348#discussion_r1775076937
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/autobahn/default.nix b/pkgs/development/python-modules/autobahn/default.nix
> @@ -87,7 +84,10 @@ buildPythonPackage rec {
>      export USE_ASYNCIO=1
>    '';
>  
> -  pytestFlagsArray = [ "--pyargs autobahn" ];
> +  pytestFlagsArray = [
> +    "--ignore=./autobahn/twisted"
> +    "./autobahn"
> +  ];

```suggestion
  pytestFlagsArray = [
    "autobahn"
  ];

  disabledTestPaths = [
    "autobahn/twisted"
  ];
```
