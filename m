From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nipap: init at v0.32.7
Date: Mon, 16 Jun 2025 01:32:24 +0000
Message-ID: <417076.rc2148910296@nixpkgs.nixlore.dev>
In-Reply-To: <417076.rc2148906570@nixpkgs.nixlore.dev>
References: <417076@nixpkgs.nixlore.dev> <417076.rc2148906570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417076#discussion_r2148910296
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nipap-cli/package.nix b/pkgs/by-name/ni/nipap-cli/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  inherit (python3Packages.nipap) version src;
> +  pyproject = true;
> +
> +  sourceRoot = "${src.name}/nipap-cli";
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail 'docutils==0.20.1' 'docutils'

Alas, this is a build system dep so relaxDeps doesn't work here (and I'm using relaxDeps anyway for all the *other* dependencies)
