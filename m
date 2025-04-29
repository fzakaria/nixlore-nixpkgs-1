From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dokieli: 0-unstable-2024-12-12 -> 0-unstable-2025-04-28
Date: Tue, 29 Apr 2025 12:38:35 +0000
Message-ID: <402757.rc2066234841@nixpkgs.nixlore.dev>
In-Reply-To: <402757.rc2065772018@nixpkgs.nixlore.dev>
References: <402757@nixpkgs.nixlore.dev> <402757.rc2065772018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402757#discussion_r2066234841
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

An interesting thing is that Ofborg appears to be building this [successfully on darwin](https://github.com/NixOS/nixpkgs/pull/402757/checks?check_run_id=41329784927), so my conclusion is that what I'm using for nixpkgs-review is the culprit here. Let's just keep it as 1 hash and examine what Ofborg gives us.
