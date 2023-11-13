From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: woodpecker-*: 1.0.5 -> 2.0.0
Date: Mon, 13 Nov 2023 22:51:16 +0000
Message-ID: <267320.rc1391787134@nixpkgs.nixlore.dev>
In-Reply-To: <267320.patch.cf75c6f3a008@nixpkgs.nixlore.dev>
References: <267320@nixpkgs.nixlore.dev> <267320.patch.cf75c6f3a008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267320#discussion_r1391787134
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/woodpecker/frontend.nix b/pkgs/development/tools/continuous-integration/woodpecker/frontend.nix
> @@ -29,7 +29,13 @@ mkYarnPackage {
> [...]
> -  ESBUILD_BINARY_PATH = lib.getExe esbuild_0_17_19;
> +  ESBUILD_BINARY_PATH = lib.getExe esbuild_0_18_20;
> +
> +  postPatch = ''
> +    substituteInPlace vite.config.ts \
> +      --replace 'src/' '/build/web/deps/woodpecker-ci/src/' \
> +      --replace 'node_modules/' '/build/web/node_modules/'
> +  '';

Currently looking for whether there is a better way to fix the build than this.
