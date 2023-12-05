From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redocly-cli: init at 1.5.0
Date: Tue, 05 Dec 2023 18:48:55 +0000
Message-ID: <272320.rc1416141949@nixpkgs.nixlore.dev>
In-Reply-To: <272320.patch.92de1d2e263e@nixpkgs.nixlore.dev>
References: <272320@nixpkgs.nixlore.dev> <272320.patch.92de1d2e263e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272320#discussion_r1416141949
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/redocly-cli/package.nix b/pkgs/by-name/re/redocly-cli/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  npmDepsHash = "sha256-BcjQ9z2i1YBt6lBqgkRcv29P/WZeuGjVSeVmekaFugM=";
> +
> +  npmBuildScript = "prepare";
> +
> +  postInstall = ''
> +    rm $out/lib/node_modules/@redocly/cli/node_modules/@redocly/{cli,openapi-core}
> +    cp -R packages/cli $out/lib/node_modules/@redocly/cli/node_modules/@redocly/cli
> +    cp -R packages/core $out/lib/node_modules/@redocly/cli/node_modules/@redocly/openapi-core

`{cli,openapi-core}` are symlinks to `../../packages/{cli,core}` because they're specified as path dependencies in `package-lock.json`. Not sure if there's a better way to fix this.
