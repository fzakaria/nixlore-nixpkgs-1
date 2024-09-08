From: "DrakeTDL" <DrakeTDL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stash: refactor; 0.25.1 -> 0.27.2; nixos/stash: init
Date: Sun, 08 Sep 2024 03:35:56 +0000
Message-ID: <323231.rc1749057398@nixpkgs.nixlore.dev>
In-Reply-To: <323231.rc1742665536@nixpkgs.nixlore.dev>
References: <323231@nixpkgs.nixlore.dev> <323231.rc1742665536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323231#discussion_r1749057398
X-GitHub-Login: DrakeTDL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stash/package.nix b/pkgs/by-name/st/stash/package.nix
> @@ -1,50 +1,149 @@
> [...]
> +    offlineCache = fetchYarnDeps {
> +      yarnLock = "${uiSrc}/yarn.lock";
> +      hash = yarnHash;
>      };
> +
> +    postPatch = ''substituteInPlace codegen.ts --replace "../../graphql/" "${src}/graphql/"'';
> +
> +    configurePhase = ''ln -s $node_modules node_modules'';

Recently discovered fetchYarnDeps and mkDerivation yarn*Hooks. I've replaced mkYarnPackage with those.
