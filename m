From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] scrutiny: init at 0.7.2 (+nix module, tests)
Date: Thu, 22 Feb 2024 21:03:55 +0000
Message-ID: <289934.rc1499931841@nixpkgs.nixlore.dev>
In-Reply-To: <289934.rc1499914677@nixpkgs.nixlore.dev>
References: <289934@nixpkgs.nixlore.dev> <289934.rc1499914677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289934#discussion_r1499931841
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scrutiny/package.nix b/pkgs/by-name/sc/scrutiny/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-UYKi+WTsasUaE6irzMAHr66k7wXyec8FXc8AWjEk0qs=";
> +  };
> +
> +  frontend = buildNpmPackage rec {
> +    inherit version;
> +    pname = "${name}-webapp";
> +    src = "${repo}/webapp/frontend";

Left as `repo` to avoid inf. recursion.
