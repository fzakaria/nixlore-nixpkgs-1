From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pid: remove nose dependency
Date: Sat, 17 Aug 2024 02:35:33 +0000
Message-ID: <334761.rc1720567447@nixpkgs.nixlore.dev>
In-Reply-To: <334761.patch.b7009ebd4811@nixpkgs.nixlore.dev>
References: <334761@nixpkgs.nixlore.dev> <334761.patch.b7009ebd4811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334761#discussion_r1720567447
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pid/default.nix b/pkgs/development/python-modules/pid/default.nix
> @@ -1,24 +1,34 @@
> [...]
>  }:
>  
>  buildPythonPackage rec {
>    pname = "pid";
>    version = "3.0.4";
> -  format = "setuptools";
> +  pyproject = true;
> +  build-system = [ setuptools ];

please move `build-system` between patches and nativeCheckInputs
