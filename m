From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] fetchPypiLegacy: init PyPi legacy API fetcher
Date: Sun, 12 Nov 2023 01:25:30 +0000
Message-ID: <266853.rc1390313642@nixpkgs.nixlore.dev>
In-Reply-To: <266853.rc1390300918@nixpkgs.nixlore.dev>
References: <266853@nixpkgs.nixlore.dev> <266853.rc1390300918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266853#discussion_r1390313642
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchpypilegacy/default.nix b/pkgs/build-support/fetchpypilegacy/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +, lib
> +, python3
> +}:
> +{
> +  # package name
> +  pname,
> +  # Package index
> +  url ? null,

It's more ergonomic to support either a singular source or a list.
Commonly you will probably only have one source to consider, but sometimes you have more.

This is analogous to how fetchurl supports either URL or urls.
