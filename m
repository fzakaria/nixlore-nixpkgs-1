From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.picologging: fix build; python313Packages.psycopg: 3.2.3 -> 3.2.4 ; litestar: build for all python version
Date: Tue, 21 Jan 2025 10:08:48 +0000
Message-ID: <374977.rc1923426898@nixpkgs.nixlore.dev>
In-Reply-To: <374977.patch.ab15e3b7e847@nixpkgs.nixlore.dev>
References: <374977@nixpkgs.nixlore.dev> <374977.patch.ab15e3b7e847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374977#discussion_r1923426898
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7552,6 +7552,10 @@ self: super: with self; {
>  
>    litemapy = callPackage ../development/python-modules/litemapy { };
>  
> +  litestar = toPythonModule (pkgs.litestar.override {
> +    python3Packages = pythonPackages;

Shouldn'ts litestar be moved under `pkgs/development/python-modules` instead and this be added to `python-packages.nix`? I'm pretty sure this is the convention for python packages.
