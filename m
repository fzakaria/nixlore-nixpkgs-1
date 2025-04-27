From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] gitlab-runner: Add main program, version check hook, and Nix update script. Fix Darwin builds.
Date: Sun, 27 Apr 2025 11:30:02 +0000
Message-ID: <397226.rc2062601828@nixpkgs.nixlore.dev>
In-Reply-To: <397226.rc2034114196@nixpkgs.nixlore.dev>
References: <397226@nixpkgs.nixlore.dev> <397226.rc2034114196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397226#discussion_r2062601828
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitlab-runner/package.nix b/pkgs/by-name/gi/gitlab-runner/package.nix
> @@ -1,80 +1,103 @@
> [...]
>  }:
>  
> -let
> -  version = "17.2.0";
> -in
> -buildGoModule rec {
> -  inherit version;
> +buildGoModule (finalAttrs: {

I removed the change to finalAttrs from here for now.
