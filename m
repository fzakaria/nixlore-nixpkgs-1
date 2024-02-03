From: "litchipi" <litchipi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Sat, 03 Feb 2024 08:50:31 +0000
Message-ID: <278454.rc1477021179@nixpkgs.nixlore.dev>
In-Reply-To: <278454.rc1476561237@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev> <278454.rc1476561237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#discussion_r1477021179
X-GitHub-Login: litchipi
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

I made a `init_db` script stored inside `$out/libexec/init_db`, I hope that's what you meant :smile:
