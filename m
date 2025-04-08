From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icestudio: 0-unstable-2024-11-18 -> 0.12-unstable-2025-03-08
Date: Tue, 08 Apr 2025 19:59:37 +0000
Message-ID: <396950.rc2033935068@nixpkgs.nixlore.dev>
In-Reply-To: <396950.rc2033908519@nixpkgs.nixlore.dev>
References: <396950@nixpkgs.nixlore.dev> <396950.rc2033908519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396950#discussion_r2033935068
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/maintainers.nix b/ci/eval/compare/maintainers.nix
> @@ -82,7 +82,7 @@ let
>    listToPing = lib.concatMap (
>      pkg:
>      builtins.map (maintainer: {
> -      id = maintainer.githubId;
> +      id = if maintainer ? githubId then maintainer.githubId else "unknown";

Note that changes to how CI runs won't be reflected in the PR that makes those changes. One needs to make a PR against the PR's branch to test whether this works.
