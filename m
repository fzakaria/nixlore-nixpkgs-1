From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monophony: init at 2.3.0
Date: Sat, 28 Oct 2023 05:33:51 +0000
Message-ID: <263242.rc1375173625@nixpkgs.nixlore.dev>
In-Reply-To: <263242.rc1375167152@nixpkgs.nixlore.dev>
References: <263242@nixpkgs.nixlore.dev> <263242.rc1375167152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263242#discussion_r1375173625
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mpris_server/default.nix b/pkgs/development/python-modules/mpris_server/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  propagatedBuildInputs = [
> +    emoji
> +    pydbus
> +    pygobject3
> +    unidecode
> +  ];
> +
> +  pythonImportsCheck = [ "mpris_server" ];

> Currently, all packages will use the test command provided by the setup.py (i.e. python setup.py test). However, this is currently deprecated https://github.com/pypa/setuptools/pull/1878 and your package should provide its own [checkPhase](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#ssec-check-phase).

It does not fail, but the test command is executed despite no tests.
