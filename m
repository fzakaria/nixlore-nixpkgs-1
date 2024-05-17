From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ares-cli: init at 3.1.1
Date: Fri, 17 May 2024 16:28:18 +0000
Message-ID: <312465.rc1605273250@nixpkgs.nixlore.dev>
In-Reply-To: <312465.rc1605265026@nixpkgs.nixlore.dev>
References: <312465@nixpkgs.nixlore.dev> <312465.rc1605265026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312465#discussion_r1605273250
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/ares-cli/package.nix b/pkgs/by-name/ar/ares-cli/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    owner = "webos-tools";
> +    repo = "cli";
> +    rev = "v${version}";
> +    hash = "sha256-HhS49jg6PrWzXEX5P+NgcznMZw4yJyI0EYoCZ8y6UeU=";
> +  };
> +
> +  yarnLock = ./yarn.lock;
> +  doDist = false;

`buildNpmPackage` works nicely with `npm-shrinkwrap`, just symlink it to `package-lock.json`.
