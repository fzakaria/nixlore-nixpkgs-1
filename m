From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: Build as a standalone without Python
Date: Tue, 24 Dec 2024 01:57:04 +0000
Message-ID: <358029.rc1896281842@nixpkgs.nixlore.dev>
In-Reply-To: <358029.patch.d2d7c7e3e36e@nixpkgs.nixlore.dev>
References: <358029@nixpkgs.nixlore.dev> <358029.patch.d2d7c7e3e36e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358029#discussion_r1896281842
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/ruff/package.nix b/pkgs/by-name/ru/ruff/package.nix
> @@ -127,7 +107,7 @@ python3Packages.buildPythonPackage rec {
>    meta = {
>      description = "Extremely fast Python linter";
>      homepage = "https://github.com/astral-sh/ruff";
> -    changelog = "https://github.com/astral-sh/ruff/releases/tag/${version}";
> +    changelog = "https://github.com/astral-sh/ruff/releases/tag/${src.tag}";

Shouldn't use `src` internals for `meta` (see #367739).
