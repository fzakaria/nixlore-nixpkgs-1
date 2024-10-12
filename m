From: "max-niederman" <max-niederman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wolfram: rename from mathematica for version >= 14.1.0
Date: Sat, 12 Oct 2024 21:36:11 +0000
Message-ID: <347648.rc1797780217@nixpkgs.nixlore.dev>
In-Reply-To: <347648.patch.78a947962492@nixpkgs.nixlore.dev>
References: <347648@nixpkgs.nixlore.dev> <347648.patch.78a947962492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347648#discussion_r1797780217
X-GitHub-Login: max-niederman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/wolfram/default.nix b/pkgs/applications/science/math/wolfram/default.nix
> @@ -58,14 +58,23 @@ let versions = callPackage ./versions.nix { };
> [...]
>    inherit cudaSupport cudaPackages;
> +
>    inherit (found-version) version lang;
> +
>    src = if source == null then found-version.src else source;
> -  name = ("mathematica"
> +
> +  basename = if lib.versionAtLeast found-version.version "14.1.0"

This causes evaluation to error because `basename` is not a valid argument to `generic.nix`.
