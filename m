From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromGitHub: use passthru instead of // to expose rev and friends; fetchgit: support adding extra passthru values
Date: Fri, 03 Jan 2025 01:33:39 +0000
Message-ID: <370432.rc1901409433@nixpkgs.nixlore.dev>
In-Reply-To: <370432.patch.34a6819fd2d2@nixpkgs.nixlore.dev>
References: <370432@nixpkgs.nixlore.dev> <370432.patch.34a6819fd2d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370432#discussion_r1901409433
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
> @@ -63,17 +64,18 @@ let
> [...]
>      } // lib.optionalAttrs (leaveDotGit != null) { inherit leaveDotGit; }
>      else {
>        url = "${baseUrl}/archive/${revWithTag}.tar.gz";
> -
> -      passthru = {
> -        inherit gitRepoUrl;
> -      };
> +      passthru = { inherit owner repo tag rev gitRepoUrl; } // passthru;

And here.
