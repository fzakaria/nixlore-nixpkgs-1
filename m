From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Create yarnBuildHook and yarnConfigHook
Date: Mon, 10 Jun 2024 07:29:27 +0000
Message-ID: <318015.rc1632714556@nixpkgs.nixlore.dev>
In-Reply-To: <318015.rc1632438140@nixpkgs.nixlore.dev>
References: <318015@nixpkgs.nixlore.dev> <318015.rc1632438140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318015#discussion_r1632714556
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-yarn-deps/default.nix b/pkgs/build-support/node/fetch-yarn-deps/default.nix
> @@ -150,4 +147,7 @@ in
>          );
>      in
>      lib.setFunctionArgs f (lib.functionArgs f) // { inherit tests; };
> +in
> +{
> +  inherit fixup-yarn-lock prefetch-yarn-deps fetchYarnDeps;

> I would probably not place an inherit here and just use the existing attr set.

Done.

> And I am also very confused how prefetch-yarn-deps worked before.

If you are confused about how the expression worked in terms of Nix, then yes it was confusing to me too at the beginning - the arguments to the expression included attributes that were reused by other attributes in the main attribute set returned by the expression.
