From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poetryPlugins.poetry-plugin-lambda-build: init at 2.1.0
Date: Fri, 30 May 2025 22:08:49 +0000
Message-ID: <412192.rc2116727963@nixpkgs.nixlore.dev>
In-Reply-To: <412192.patch.789fca0fa034@nixpkgs.nixlore.dev>
References: <412192@nixpkgs.nixlore.dev> <412192.patch.789fca0fa034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412192#discussion_r2116727963
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/poetry/plugins/poetry-plugin-lambda-build.nix b/pkgs/by-name/po/poetry/plugins/poetry-plugin-lambda-build.nix
> @@ -0,0 +1,63 @@
> [...]
> +    export POETRY_VIRTUALENVS_PATH=$TMPDIR/.cache/pypoetry/virtualenvs
> +  '';
> +
> +  # it's kinda stupid to include this here, but maybe upstream would be open to
> +  # including it.
> +  postPatch = ''
> +    substituteInPlace tests/test_builds.py \
> +      --replace 'if platform.system() == "Darwin":' \

```suggestion
      --replace-fail 'if platform.system() == "Darwin":' \
```
