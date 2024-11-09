From: "flandweber" <flandweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: add git signature verification
Date: Sat, 09 Nov 2024 22:13:52 +0000
Message-ID: <330457.rc1835536134@nixpkgs.nixlore.dev>
In-Reply-To: <330457.patch.075850d3be5d@nixpkgs.nixlore.dev>
References: <330457@nixpkgs.nixlore.dev> <330457.patch.075850d3be5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330457#discussion_r1835536134
X-GitHub-Login: flandweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
> @@ -97,5 +112,10 @@ stdenvNoCC.mkDerivation {
>    passthru = {
>      gitRepoUrl = url;
>    };
> -}
> +};
> +in
> +if verifyCommit || verifyTag then
> +  (import ./verify.nix { inherit lib runCommand writeShellApplication writeText git openssh gnupg; } { inherit name rev verifyCommit verifyTag publicKeys leaveDotGit fetchresult; })

I thought about using `callPackage` here but I can't say which would be idiomatic.
