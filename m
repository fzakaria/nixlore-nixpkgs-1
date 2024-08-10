From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pygeoip: drop
Date: Sat, 10 Aug 2024 19:02:15 +0000
Message-ID: <330509.rc1712690104@nixpkgs.nixlore.dev>
In-Reply-To: <330509.patch.33f43c502df0@nixpkgs.nixlore.dev>
References: <330509@nixpkgs.nixlore.dev> <330509.patch.33f43c502df0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330509#discussion_r1712690104
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sopel/default.nix b/pkgs/development/python-modules/sopel/default.nix
> @@ -28,43 +29,48 @@ buildPythonPackage rec {
> [...]
>      pytz
>      sqlalchemy
>      xmltodict
> +    importlib-metadata
>    ];
>  
> -  nativeCheckInputs = [ pytestCheckHook ];
> +  pythonRemoveDeps = [ "sopel" ];

Should this be `"sopel-help"`?
