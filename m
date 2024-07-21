From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.clingo: init
Date: Sun, 21 Jul 2024 16:12:37 +0000
Message-ID: <327955.rc1685771131@nixpkgs.nixlore.dev>
In-Reply-To: <327955.rc1685769937@nixpkgs.nixlore.dev>
References: <327955@nixpkgs.nixlore.dev> <327955.rc1685769937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327955#discussion_r1685771131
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

That bit of code was copied over from brainflow, which was necessary there because of FFI; I assumed it would be necessary here too. I'll try removing it and seeing if it still works.
