From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/build-support/node: add fetchBunDeps and bun build hooks
Date: Sun, 08 Jun 2025 17:31:51 +0000
Message-ID: <414837.rc2134780633@nixpkgs.nixlore.dev>
In-Reply-To: <414837.patch.a59d2ae679c4@nixpkgs.nixlore.dev>
References: <414837@nixpkgs.nixlore.dev> <414837.patch.a59d2ae679c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414837#discussion_r2134780633
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-bun-deps/default.nix b/pkgs/build-support/node/fetch-bun-deps/default.nix
> @@ -0,0 +1,190 @@
> [...]
> +    installPhase = ''
> +      runHook preInstall
> +
> +      mkdir -p $out/bin $out/libexec
> +
> +      cp ${./common.js} $out/libexec/common.js
> +      cp ${./parser.js} $out/libexec/parser.js
> +      cp ${./index.js} $out/libexec/index.js

optional: use `install` in place of `cp` and get rid of the `mkdir` line
