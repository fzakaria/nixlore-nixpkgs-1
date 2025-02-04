From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtiff: fix static (properly)
Date: Tue, 04 Feb 2025 14:03:17 +0000
Message-ID: <379305.rc1941237153@nixpkgs.nixlore.dev>
In-Reply-To: <379305.patch.83ccb8686115@nixpkgs.nixlore.dev>
References: <379305@nixpkgs.nixlore.dev> <379305.patch.83ccb8686115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379305#discussion_r1941237153
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libtiff/package.nix b/pkgs/by-name/li/libtiff/package.nix
> @@ -43,7 +43,12 @@ stdenv.mkDerivation (finalAttrs: {
>      # libc++abi 11 has an `#include <version>`, this picks up files name
>      # `version` in the project's include paths
>      ./rename-version.patch
> -    ./static.patch
> +
> +    (fetchpatch {
> +      name = "static.patch";

can you add the link to the relevant merge request?
