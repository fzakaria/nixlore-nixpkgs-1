From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nipap: init at v0.32.7
Date: Mon, 16 Jun 2025 01:34:10 +0000
Message-ID: <417076.rc2148911293@nixpkgs.nixlore.dev>
In-Reply-To: <417076.rc2148906919@nixpkgs.nixlore.dev>
References: <417076@nixpkgs.nixlore.dev> <417076.rc2148906919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417076#discussion_r2148911293
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nipap-www/package.nix b/pkgs/by-name/ni/nipap-www/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  postPatch = ''
> +    # Load Flask config additionally from FLASK_ environment variables.
> +    # This makes providing secrets easier.
> +    sed -i nipapwww/__init__.py \
> +      -e '/^\s*app =/a\    app.config.from_prefixed_env()'
> +  '';
> +
> +  pythonRelaxDeps = true; # deps are tightly specified

It does also take Boolean true to mean "just indiscriminately do it" - it's not useful to list all the deps here again, because all of them are precisely specified to the point version (they're all basically hand locked but in pyproject.toml), so this is cleaner than the alternative, unfortunately.

This project is packaged a bit weirdly upstream, although I appreciate that they're pretty minimal on their dependencies.
