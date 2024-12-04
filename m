From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: add git signature verification
Date: Wed, 04 Dec 2024 22:26:38 +0000
Message-ID: <330457.rc1870363625@nixpkgs.nixlore.dev>
In-Reply-To: <330457.rc1835536134@nixpkgs.nixlore.dev>
References: <330457@nixpkgs.nixlore.dev> <330457.rc1835536134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330457#discussion_r1870363625
X-GitHub-Login: nicoonoclaste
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

`callPackage` would be the normal thing to use, yes.
