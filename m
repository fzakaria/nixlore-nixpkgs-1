From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.neo: drop nose dependency
Date: Wed, 31 Jul 2024 18:34:35 +0000
Message-ID: <330882.rc1698945010@nixpkgs.nixlore.dev>
In-Reply-To: <330882.rc1698936560@nixpkgs.nixlore.dev>
References: <330882@nixpkgs.nixlore.dev> <330882.rc1698936560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330882#discussion_r1698945010
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/neo/default.nix b/pkgs/development/python-modules/neo/default.nix
> @@ -30,11 +32,16 @@ buildPythonPackage rec {
> [...]
> +    which
> +  ];
>  
> -  checkPhase = ''
> -    nosetests --exclude=iotest
> -  '';
> +  disabledTestPaths = [
> +    # No such file or directory: '/homeless-shelter/hdf5_plugin_path_maxwell'

It works.... but now it tries to fetch something for the internet :<
```
FAILED neo/test/rawiotest/test_maxwellrawio.py::TestMaxwellRawIO::test_read_all - urllib.error.URLError: <urlopen error [Errno -3] Temporary failure in name ...
```
