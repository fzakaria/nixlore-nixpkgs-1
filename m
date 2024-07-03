From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Create yarnBuildHook and yarnConfigHook
Date: Wed, 03 Jul 2024 16:35:40 +0000
Message-ID: <318015.rc1664473372@nixpkgs.nixlore.dev>
In-Reply-To: <318015.rc1664011235@nixpkgs.nixlore.dev>
References: <318015@nixpkgs.nixlore.dev> <318015.rc1664011235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318015#discussion_r1664473372
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/postlight-parser/package.nix b/pkgs/by-name/po/postlight-parser/package.nix
> @@ -1,36 +1,53 @@
> [...]
> +  # distributed and wrapped by npmHooks.npmInstallHook
> +  yarnBuildScript = "lint";
> +  postBuild = ''
> +    yarn --offline run rollup -c
> +  '';
> +  # Tries to download stuff from the internet in this phase.
> +  dontNpmPrune = true;
> +

> The stripping takes ages looking at all the JS files which don't need it.

I agree, but this is a general comment about the default `fixupPhase` of `node` related projects. Is there a particular reason you focused here on `postlight-master`? Perhaps in general we should set `stripExclude` in node projects... In anycase, I think this discussion is out of scope for this PR. The issue you mentioned was present with `mkYarnPackage` as well.
