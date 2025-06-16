From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nipap: init at v0.32.7
Date: Mon, 16 Jun 2025 01:36:00 +0000
Message-ID: <417076.rc2148912339@nixpkgs.nixlore.dev>
In-Reply-To: <417076.rc2148906919@nixpkgs.nixlore.dev>
References: <417076@nixpkgs.nixlore.dev> <417076.rc2148906919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417076#discussion_r2148912339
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

As a reference, https://nixos.org/manual/nixpkgs/stable/#using-pythonrelaxdepshook documents that it takes a bool, about halfway through the section.
