From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _2ship2harkinian: 1.0.2 -> 3.0.1
Date: Sun, 06 Dec 2026 19:28:39 +0000
Message-ID: <342171.rc4818418697@nixpkgs.nixlore.dev>
In-Reply-To: <342171.patch.7bf0c57a579f@nixpkgs.nixlore.dev>
References: <342171@nixpkgs.nixlore.dev> <342171.patch.7bf0c57a579f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342171#discussion_r4818418697
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_2/_2ship2harkinian/package.nix b/pkgs/by-name/_2/_2ship2harkinian/package.nix
> @@ -97,19 +106,27 @@ let
> [...]
>      tag = finalAttrs.version;
> -    hash = "sha256-1iSFzroKxwFpsIGNMetSlQKTKRWCy7QtgCTepFdSeY8=";
> +    hash = "sha256-EC8o5FIP/eXa+0LZt0C8EWHzKVAniv9SIXkZdbibcxg=";
>      fetchSubmodules = true;
> +    deepClone = true;
> +    postFetch = ''
> +      cd $out
> +      git branch --show-current > GIT_BRANCH

Due to the `nix-prefetch-git` script's behaviour, the content of `GIT_BRANCH` will always be `fetchgit` (the default branch name used by `nix-prefetch-git`).

Is this intended?
