From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Fri, 02 Feb 2024 21:19:07 +0000
Message-ID: <278454.rc1476741061@nixpkgs.nixlore.dev>
In-Reply-To: <278454.rc1476561237@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev> <278454.rc1476561237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#discussion_r1476741061
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +    pytestCheckHook
> +  ];
> +
> +  passthru = {
> +    init_db = pkg: writeShellScript "init-mealie-db" ''
> +      export PYTHONPATH=${python.pkgs.makePythonPath ([pkg] ++ propagatedBuildInputs)}
> +      ${python.interpreter} ${pkg}/${python.sitePackages}/mealie/db/init_db.py
> +    '';

Oh indeed, it cannot do that. Sorry for the suggestion, I had assumed that it could. In that case you'd have to pass the package to itself or simply make this an executable in `libexec` as I initially recommended.
