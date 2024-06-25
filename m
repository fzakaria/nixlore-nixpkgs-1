From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.ffcv: fix tests
Date: Tue, 25 Jun 2024 12:02:15 +0000
Message-ID: <322042.rc1652676149@nixpkgs.nixlore.dev>
In-Reply-To: <322042.patch.968cbb1fb658@nixpkgs.nixlore.dev>
References: <322042@nixpkgs.nixlore.dev> <322042.patch.968cbb1fb658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322042#discussion_r1652676149
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ffcv/default.nix b/pkgs/development/python-modules/ffcv/default.nix
> @@ -24,16 +34,15 @@ buildPythonPackage rec {
>      hash = "sha256-L2mwGFivq/gtAw+1D6U2jbW6VxYgetHX7OUrjwyybqE=";
>    };
>  
> +  build-system = [ setuptools ];

Sorry I didn't mention this in advance: `build-system` (`dependencies`) go somewhere near `nativeBuildInputs` (`buildInputs`), and `postPatch` goes right after `src` and `patches`. It's a formatting shtick...
