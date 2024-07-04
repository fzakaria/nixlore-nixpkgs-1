From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Create yarnBuildHook and yarnConfigHook
Date: Thu, 04 Jul 2024 00:04:35 +0000
Message-ID: <318015.rc1664921732@nixpkgs.nixlore.dev>
In-Reply-To: <318015.rc1664011235@nixpkgs.nixlore.dev>
References: <318015@nixpkgs.nixlore.dev> <318015.rc1664011235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318015#discussion_r1664921732
X-GitHub-Login: viraptor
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

> Is there a particular reason you focused here on postlight-master?

I'm the maintainer for this package, so this is the one I tested :)
