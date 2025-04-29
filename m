From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dokieli: 0-unstable-2024-12-12 -> 0-unstable-2025-04-28
Date: Tue, 29 Apr 2025 11:11:17 +0000
Message-ID: <402757.rc2066093866@nixpkgs.nixlore.dev>
In-Reply-To: <402757.rc2065772018@nixpkgs.nixlore.dev>
References: <402757@nixpkgs.nixlore.dev> <402757.rc2065772018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402757#discussion_r2066093866
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dokieli/package.nix b/pkgs/by-name/do/dokieli/package.nix
> @@ -2,34 +2,33 @@
> [...]
> -        "sha256-bw5HszcHZ60qgYgm4qfhZEYXjJAQ2DXhWU0Reqb9VpQ="
> -      else
> -        "sha256-rwHBDBWZe4cdTyL7lNkB4nlpd5MWzbTU6kzdLBWcq0M=";
> +  passthru.updateScript = unstableGitUpdater { };
> +
> +  offlineCache = yarn-berry.fetchYarnBerryDeps {
> +    inherit (finalAttrs) src;
> +    hash = "sha256-ROGLDrLrvFRbnIDSrrklMYUa1TCf/cfgucQzG7FnSBc=";

> You want to use a combination of `nix-prefetch-url` and `nix-hash`, see also [this thread](https://github.com/NixOS/nixpkgs/pull/394444#discussion_r2051431395) for a similar question.

Thanks for the suggestion, but that won't work in this case since we're not fetching a file, right?
