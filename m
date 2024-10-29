From: "zupo" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Convert elm-review from node2nix to buildNpmPackage
Date: Tue, 29 Oct 2024 08:54:40 +0000
Message-ID: <351767.rc1820373909@nixpkgs.nixlore.dev>
In-Reply-To: <351767.rc1818293885@nixpkgs.nixlore.dev>
References: <351767@nixpkgs.nixlore.dev> <351767.rc1818293885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351767#discussion_r1820373909
X-GitHub-Login: zupo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/elm-review/default.nix b/pkgs/development/compilers/elm/packages/elm-review/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  postPatch = ''
> +    sed -i '/elm-tooling install/d' package.json
> +  '';
> +
> +  dontNpmBuild = true;
> +
> +  meta = {
> +    changelog = "https://github.com/jfmengels/node-elm-review/blob/v${src.rev}/CHANGELOG.md";

This packages seems to use the `v` prefix: https://github.com/jfmengels/node-elm-review/releases

https://github.com/jfmengels/node-elm-review/blob/2.12.0/CHANGELOG.md returns 404.
