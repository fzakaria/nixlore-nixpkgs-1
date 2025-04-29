From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dokieli: 0-unstable-2024-12-12 -> 0-unstable-2025-04-28
Date: Tue, 29 Apr 2025 08:16:51 +0000
Message-ID: <402757.rc2065764270@nixpkgs.nixlore.dev>
In-Reply-To: <402757.patch.3c30b72f6010@nixpkgs.nixlore.dev>
References: <402757@nixpkgs.nixlore.dev> <402757.patch.3c30b72f6010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402757#discussion_r2065764270
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dokieli/package.nix b/pkgs/by-name/do/dokieli/package.nix
> @@ -2,34 +2,33 @@
> [...]
> +  passthru.updateScript = unstableGitUpdater { };
> +
> +  offlineCache = yarn-berry.fetchYarnBerryDeps {
> +    inherit (finalAttrs) src;
> +    hash = "sha256-ROGLDrLrvFRbnIDSrrklMYUa1TCf/cfgucQzG7FnSBc=";
>    };
>  
>    installPhase = ''

Please add the `preInstall` and `postInstall` hooks ([see docs](https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/stdenv.chapter.md#phases-sec-stdenv-phases))
