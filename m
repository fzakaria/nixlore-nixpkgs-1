From: "gungun974" <gungun974@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fish-lsp: init at 1.0.7
Date: Tue, 18 Jun 2024 12:43:47 +0000
Message-ID: <320463.rc1644403000@nixpkgs.nixlore.dev>
In-Reply-To: <320463.rc1643889255@nixpkgs.nixlore.dev>
References: <320463@nixpkgs.nixlore.dev> <320463.rc1643889255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320463#discussion_r1644403000
X-GitHub-Login: gungun974
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/fish-lsp/default.nix b/pkgs/development/tools/language-servers/fish-lsp/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +  };
> +
> +  yarnDeps = fetchYarnDeps {
> +    yarnLock = "${src}/yarn.lock";
> +    hash = "sha256-hmaLWO1Sj+2VujrGD2A+COfVE2D+tCnxyojjq1512K4=";
> +  };
> +in
> +  stdenv.mkDerivation

I got some reason to why not using `mkYarnPackage`. 

First the documentation about `mkYarnPackage` is none.

Second with some scraping of existing `mkYarnPackage` I still have issue in my packing since by default I didn't have in my derivation, the source. They was in a `deps/{pname}` directory.

Third, even when I'm switching to this directory, the build script for the wasm made by the author was failing to work since it's try to find a file in the `node_modules` of the directory and not the parent `node_modules`.

So in my search of usage for `mkYarnPackage` I stumble across the packaging of `pkgs/tools/networking/ratman/` which directly use `fetchYarnDeps` and configure yarn to create a `node_modules` directly in the right directory.

Also `stdenv.mkDerivation` directly copy to the source directory the `src`.
