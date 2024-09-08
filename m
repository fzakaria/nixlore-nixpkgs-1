From: "DrakeTDL" <DrakeTDL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stash: refactor; 0.25.1 -> 0.27.2; nixos/stash: init
Date: Sun, 08 Sep 2024 00:14:19 +0000
Message-ID: <323231.rc1749011143@nixpkgs.nixlore.dev>
In-Reply-To: <323231.rc1742666142@nixpkgs.nixlore.dev>
References: <323231@nixpkgs.nixlore.dev> <323231.rc1742666142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323231#discussion_r1749011143
X-GitHub-Login: DrakeTDL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stash/package.nix b/pkgs/by-name/st/stash/package.nix
> @@ -1,50 +1,149 @@
> [...]
> +    packageJSON = ./package.json;
> +
> +    offlineCache = fetchYarnDeps {
> +      yarnLock = "${uiSrc}/yarn.lock";
> +      hash = yarnHash;
>      };
> +
> +    postPatch = ''substituteInPlace codegen.ts --replace "../../graphql/" "${src}/graphql/"'';

added the substituteInPlace suggestion
