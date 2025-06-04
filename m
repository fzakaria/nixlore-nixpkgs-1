From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: migrate `rev = "refs/tags/..."` to `tag`
Date: Wed, 04 Jun 2025 23:21:29 +0000
Message-ID: <414087.rc2127586036@nixpkgs.nixlore.dev>
In-Reply-To: <414087.rc2127572254@nixpkgs.nixlore.dev>
References: <414087@nixpkgs.nixlore.dev> <414087.rc2127572254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414087#discussion_r2127586036
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/commitlint-rs/package.nix b/pkgs/by-name/co/commitlint-rs/package.nix
> @@ -29,7 +29,7 @@ rustPlatform.buildRustPackage rec {
>    meta = {
>      description = "Lint commit messages with conventional commit messages";
>      homepage = "https://keisukeyamashita.github.io/commitlint-rs";
> -    changelog = "https://github.com/KeisukeYamashita/commitlint-rs/releases/tag/${src.rev}";
> +    changelog = "https://github.com/KeisukeYamashita/commitlint-rs/releases/tag/v${version}";

I agree and I have strong preference for something that doesn't require changing the changelog URL whenever the tag format changes, especially since @r-ryantm does the latter automatically.
