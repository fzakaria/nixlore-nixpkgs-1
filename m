From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] gitlab-runner: Add main program, version check hook, and Nix update script. Fix Darwin builds.
Date: Sun, 27 Apr 2025 12:16:40 +0000
Message-ID: <397226.rc2062612309@nixpkgs.nixlore.dev>
In-Reply-To: <397226.rc2062606571@nixpkgs.nixlore.dev>
References: <397226@nixpkgs.nixlore.dev> <397226.rc2062606571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397226#discussion_r2062612309
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitlab-runner/package.nix b/pkgs/by-name/gi/gitlab-runner/package.nix
> @@ -1,28 +1,16 @@
> [...]
> +  nix-update-script,
> +  versionCheckHook,
>  }:
>  
> -let
> -  version = "17.2.0";
> -in
>  buildGoModule rec {

This is literally the change that I *removed* from this PR to make it work on release-24.11, because finalAttrs for go is not available, yet.
