From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poetryPlugins.poetry-plugin-lambda-build: init at 2.1.0
Date: Fri, 30 May 2025 22:12:59 +0000
Message-ID: <412192.rc2116748338@nixpkgs.nixlore.dev>
In-Reply-To: <412192.patch.789fca0fa034@nixpkgs.nixlore.dev>
References: <412192@nixpkgs.nixlore.dev> <412192.patch.789fca0fa034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412192#discussion_r2116748338
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/poetry/plugins/poetry-plugin-lambda-build.nix b/pkgs/by-name/po/poetry/plugins/poetry-plugin-lambda-build.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  preCheck = ''
> +    export POETRY_CACHE_DIR=$TMPDIR/.cache/pypoetry
> +    export POETRY_VIRTUALENVS_PATH=$TMPDIR/.cache/pypoetry/virtualenvs
> +  '';
> +
> +  # it's kinda stupid to include this here, but maybe upstream would be open to
> +  # including it.

Why is it stupid? I don't understand the point of this comment.
Did you open an upstream issue?
Why not set `autouse=False` (and add a comment with the reason) if you want to disable the fixture?
Anyway, this patch seems entirely unnecessary.
