From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README.md: clarify guidelines for `meta.mainProgram`
Date: Wed, 17 Jan 2024 11:31:52 +0000
Message-ID: <281490.rc1455319977@nixpkgs.nixlore.dev>
In-Reply-To: <281490.rc1455207666@nixpkgs.nixlore.dev>
References: <281490@nixpkgs.nixlore.dev> <281490.rc1455207666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281490#discussion_r1455319977
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -384,7 +384,7 @@ All versions of a package _must_ be included in `all-packages.nix` to make sure
>  * `meta.license` must be set and match the upstream license.
>    * If there is no upstream license, `meta.license` should default to `lib.licenses.unfree`.
>    * If in doubt, try to contact the upstream developers for clarification.
> -* `meta.mainProgram` must be set when appropriate.
> +* `meta.mainProgram` must be set when there is any main binary for the package in `$out/bin`. Do not set this to `pname`; use a hardcoded string.

imagemagick's `magick` is a different case, actually they recommend using `magick` directly, and the old binaries are only there for backwards compat

The old binaries are even just symlinks to `magick` as iirc it just changes the behaviour based on arg 0.
