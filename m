From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.clingo: init
Date: Wed, 21 Aug 2024 01:46:55 +0000
Message-ID: <327955.rc1724181520@nixpkgs.nixlore.dev>
In-Reply-To: <327955.rc1685769937@nixpkgs.nixlore.dev>
References: <327955@nixpkgs.nixlore.dev> <327955.rc1685769937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327955#discussion_r1724181520
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clingo/default.nix b/pkgs/development/python-modules/clingo/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  dependencies = [ cffi ];
> +  nativeBuildInputs = [ python ];
> +  buildInputs = [ clingo ];
> +
> +  postInstall = ''
> +    mkdir -p "$out/${python.sitePackages}/clingo/lib/"
> +    cp -Tr "${clingo}/lib" "$out/${python.sitePackages}/clingo/lib/"

Okay, I think I get the issue. I'll probably just patch the setup.py
