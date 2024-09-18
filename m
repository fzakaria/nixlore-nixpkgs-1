From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: add git signature verification
Date: Wed, 18 Sep 2024 09:02:11 +0000
Message-ID: <330457.rc1764673512@nixpkgs.nixlore.dev>
In-Reply-To: <330457.patch.075850d3be5d@nixpkgs.nixlore.dev>
References: <330457@nixpkgs.nixlore.dev> <330457.patch.075850d3be5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330457#discussion_r1764673512
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
> @@ -84,7 +87,9 @@ stdenvNoCC.mkDerivation {
>    # > from standard in as a newline-delimited list instead of from the arguments.
>    sparseCheckout = builtins.concatStringsSep "\n" sparseCheckout;
>  
> -  inherit url rev leaveDotGit fetchLFS fetchSubmodules deepClone branchName nonConeMode postFetch;
> +  inherit url rev fetchLFS fetchSubmodules deepClone branchName nonConeMode postFetch;
> +
> +  leaveDotGit = leaveDotGit || verifyCommit || verifyTag;

Would it be possible to perform verification directly in the first pass?

Otherwise we are introducing a performance/security tradeoff, and some people may choose not to enable signature verification, to avoid bloating the source size in the store.
