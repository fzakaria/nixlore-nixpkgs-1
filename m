From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Convert elm-review from node2nix to buildNpmPackage
Date: Mon, 28 Oct 2024 02:28:06 +0000
Message-ID: <351767.rc1818294253@nixpkgs.nixlore.dev>
In-Reply-To: <351767.patch.af4690bdf09e@nixpkgs.nixlore.dev>
References: <351767@nixpkgs.nixlore.dev> <351767.patch.af4690bdf09e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351767#discussion_r1818294253
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/elm-review/default.nix b/pkgs/development/compilers/elm/packages/elm-review/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  dontNpmBuild = true;
> +
> +  meta = {
> +    changelog = "https://github.com/jfmengels/node-elm-review/blob/v${src.rev}/CHANGELOG.md";
> +    description = "Analyzes Elm projects, to help find mistakes before your users find them";
> +    mainProgram = "elm-review";
> +    homepage = "https://package.elm-lang.org/packages/jfmengels/elm-review/${version}";

I suggest
```suggestion
    homepage = "https://github.com/jfmengels/node-elm-review";
```
or
```suggestion
    homepage = "https://package.elm-lang.org/packages/jfmengels/elm-review/latest/";
```
