From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] berkeleydb: skip tests on macOS to fix build
Date: Fri, 20 Sep 2024 10:41:59 +0000
Message-ID: <343230.rc1768388373@nixpkgs.nixlore.dev>
In-Reply-To: <343230.patch.52fd714a8470@nixpkgs.nixlore.dev>
References: <343230@nixpkgs.nixlore.dev> <343230.patch.52fd714a8470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343230#discussion_r1768388373
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/berkeleydb/default.nix b/pkgs/development/python-modules/berkeleydb/default.nix
> @@ -19,6 +20,8 @@ buildPythonPackage rec {
>  
>    build-system = [ setuptools ];
>  
> +  doCheck = !stdenv.isDarwin;

Please note what has failed on darwin (and possible reason, if you have)
