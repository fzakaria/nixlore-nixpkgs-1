From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromGitHub: use of the API endpoint only when fetching tarball
Date: Wed, 12 Mar 2025 09:31:47 +0000
Message-ID: <388166.rc1991046619@nixpkgs.nixlore.dev>
In-Reply-To: <388166.patch.f19cf904b182@nixpkgs.nixlore.dev>
References: <388166@nixpkgs.nixlore.dev> <388166.patch.f19cf904b182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388166#discussion_r1991046619
X-GitHub-Login: me-and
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

```suggestion
      let machineName = if githubBase == "github.com" && !useFetchGit then "api.github.com" else githubBase;
```

The issue here is going to be that, when we're using `fetchgit`, we're setting credentials for `api.github.com` rather than `github.com`; whether we're using `fetchgit` is determined by the value of `useFetchGit`, and `forceFetchGit` is only one of the reasons we might do that.
