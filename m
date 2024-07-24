From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] datalad-gooey: init at unstable-2024-02-20
Date: Wed, 24 Jul 2024 06:09:11 +0000
Message-ID: <329403.rc1689189615@nixpkgs.nixlore.dev>
In-Reply-To: <329403.rc1688760653@nixpkgs.nixlore.dev>
References: <329403@nixpkgs.nixlore.dev> <329403.rc1688760653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329403#discussion_r1689189615
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datalad-next/default.nix b/pkgs/development/python-modules/datalad-next/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +    more-itertools
> +  ];
> +
> +  preCheck = ''
> +    export HOME=$TMPDIR
> +  '';
> +
> +  nativeCheckInputs = [

No. That changed when the new PEP builder came. Please see https://nixos.org/manual/nixpkgs/unstable/#buildpythonpackage-function :
> In the [installCheck](https://nixos.org/manual/nixpkgs/unstable/#ssec-installCheck-phase) phase, ${python.interpreter} -m pytest is run.
>By default tests are run because [doCheck = true](https://nixos.org/manual/nixpkgs/unstable/#var-stdenv-doCheck).
