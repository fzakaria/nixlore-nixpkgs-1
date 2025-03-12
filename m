From: "OlivierLDff" <OlivierLDff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromGitHub: use of the API endpoint only when fetching tarball
Date: Wed, 12 Mar 2025 10:05:27 +0000
Message-ID: <388166.rc1991109835@nixpkgs.nixlore.dev>
In-Reply-To: <388166.rc1991046619@nixpkgs.nixlore.dev>
References: <388166@nixpkgs.nixlore.dev> <388166.rc1991046619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388166#discussion_r1991109835
X-GitHub-Login: OlivierLDff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
> @@ -44,7 +44,10 @@ let
>      else fetchzip;
>    privateAttrs = lib.optionalAttrs private {
>      netrcPhase =
> -      let machineName = if githubBase == "github.com" then "api.github.com" else githubBase;
> +      # When using private repos:
> +      # - Fetching with git works using https://github.com but not with the GitHub API endpoint
> +      # - Fetching a tarball from a private repo requires to use the GitHub API endpoint
> +      let machineName = if githubBase == "github.com" && !forceFetchGit then "api.github.com" else githubBase;

Indeed you are right, I was so focus on fixing my own problem that I didn't have a broader look!
