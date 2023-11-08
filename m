From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.htmllistparse: init at 0.6.1
Date: Wed, 08 Nov 2023 16:30:27 +0000
Message-ID: <266267.rc1386900664@nixpkgs.nixlore.dev>
In-Reply-To: <266267.rc1386770273@nixpkgs.nixlore.dev>
References: <266267@nixpkgs.nixlore.dev> <266267.rc1386770273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266267#discussion_r1386900664
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5092,6 +5092,8 @@ self: super: with self; {
>  
>    htmllaundry = callPackage ../development/python-modules/htmllaundry { };
>  
> +  htmllistparse = callPackage ../development/python-modules/htmllistparse { };
> +

> Even if it was a standalone python application, it would still have to reside in the python-modules folder and be called from python-packages.nix; since it requires the pythonPackages callPackage to be used.

The python applications should not be in python-modules. It can be called from top-level using python3Packages.buildPythonApplication.

You can see some examples by running the following command.
`rg buildPythonApplication pkgs/by-name/`
