From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] berkeleydb: skip tests on macOS to fix build
Date: Fri, 20 Sep 2024 11:45:16 +0000
Message-ID: <343230.rc1768456740@nixpkgs.nixlore.dev>
In-Reply-To: <343230.rc1768388373@nixpkgs.nixlore.dev>
References: <343230@nixpkgs.nixlore.dev> <343230.rc1768388373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343230#discussion_r1768456740
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/berkeleydb/default.nix b/pkgs/development/python-modules/berkeleydb/default.nix
> @@ -19,6 +20,8 @@ buildPythonPackage rec {
>  
>    build-system = [ setuptools ];
>  
> +  doCheck = !stdenv.isDarwin;

It looks like all the tests fail quite comprehensively on Hydra. Are we sure this package actually works okay on Darwin?
