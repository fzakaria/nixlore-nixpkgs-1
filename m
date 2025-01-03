From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromGitHub: use passthru instead of // to expose rev and friends; fetchgit: support adding extra passthru values
Date: Fri, 03 Jan 2025 01:33:32 +0000
Message-ID: <370432.rc1901409413@nixpkgs.nixlore.dev>
In-Reply-To: <370432.patch.34a6819fd2d2@nixpkgs.nixlore.dev>
References: <370432@nixpkgs.nixlore.dev> <370432.patch.34a6819fd2d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370432#discussion_r1901409413
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
> @@ -63,17 +64,18 @@ let
>  
>    fetcherArgs = (if useFetchGit
>      then {
> -      inherit tag rev deepClone fetchSubmodules sparseCheckout fetchLFS; url = gitRepoUrl;
> +      inherit tag rev deepClone fetchSubmodules sparseCheckout fetchLFS;
> +      url = gitRepoUrl;
> +      passthru = { inherit owner repo; } // passthru;

Same update ordering question here.
