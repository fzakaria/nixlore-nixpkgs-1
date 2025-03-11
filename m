From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.textual: 1.0.0 -> 2.1.2
Date: Tue, 11 Mar 2025 10:49:21 +0000
Message-ID: <382551.rc1988956320@nixpkgs.nixlore.dev>
In-Reply-To: <382551.rc1988604644@nixpkgs.nixlore.dev>
References: <382551@nixpkgs.nixlore.dev> <382551.rc1988604644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382551#discussion_r1988956320
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textual/default.nix b/pkgs/development/python-modules/textual/default.nix
> @@ -105,7 +108,7 @@ buildPythonPackage rec {
>    meta = {
>      description = "TUI framework for Python inspired by modern web development";
>      homepage = "https://github.com/Textualize/textual";
> -    changelog = "https://github.com/Textualize/textual/releases/tag/v${version}";
> +    changelog = "https://github.com/Textualize/textual/releases/tag/${src.tag}";

I think both can break equally: if we need to switch to an unstable version, `src.tag` and `version` would produce an incorrect link to the changelog, but `src.tag` will cause an eval failure, so it doesn't hide the problem.

I'll add the `CHANGELOG.md` at the path, thanks for that!
