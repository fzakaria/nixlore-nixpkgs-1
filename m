From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: move to buildPythonPackage
Date: Thu, 24 Oct 2024 16:06:56 +0000
Message-ID: <350654.rc1815312241@nixpkgs.nixlore.dev>
In-Reply-To: <350654@nixpkgs.nixlore.dev>
References: <350654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350654#discussion_r1815312241
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-lsp-ruff/default.nix b/pkgs/development/python-modules/python-lsp-ruff/default.nix
> @@ -32,8 +32,8 @@ buildPythonPackage rec {
>    postPatch = ''
>      # ruff binary is used directly, the ruff python package is not needed
>      sed -i '/"ruff>=/d' pyproject.toml
> -    sed -i 's|sys.executable, "-m", "ruff"|"${ruff}/bin/ruff"|' pylsp_ruff/plugin.py
> -    sed -i -e '/sys.executable/,+2c"${ruff}/bin/ruff",' -e 's|assert "ruff" in call_args|assert "${ruff}/bin/ruff" in call_args|' tests/test_ruff_lint.py
> +    sed -i 's|sys.executable, "-m", "ruff"|"${lib.getExe ruff}"|' pylsp_ruff/plugin.py
> +    sed -i -e '/sys.executable/,+2c"${lib.getExe ruff}",' -e 's|assert "ruff" in call_args|assert "${lib.getExe ruff}" in call_args|' tests/test_ruff_lint.py

Maybe the bin output should be the default one aka the first entry in outputs?
