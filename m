From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.hickle: fix testing with numpy 2.3
Date: Fri, 04 Jul 2025 03:36:47 +0000
Message-ID: <420940.rc2184243129@nixpkgs.nixlore.dev>
In-Reply-To: <420940.patch.6dc1e9576963@nixpkgs.nixlore.dev>
References: <420940@nixpkgs.nixlore.dev> <420940.patch.6dc1e9576963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420940#discussion_r2184243129
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hickle/default.nix b/pkgs/development/python-modules/hickle/default.nix
> @@ -34,6 +34,12 @@ buildPythonPackage rec {
>        url = "https://github.com/cjwatson/hickle/commit/246d8e82c805e2e49ea0abd39abc9b2d800bde59.patch";
>        hash = "sha256-IEVw2K7S1nCkzgn9q0xghm4brfXcallNjzXpt2cRq1M=";
>      })
> +    # fixes test failing with numpy 2.3 as ndarray.tostring was deleted
> +    # FIXME: delete once https://github.com/telegraphic/hickle/pull/187 is merged
> +    (fetchpatch {
> +      url = "https://github.com/taranarmo/hickle/commit/7a0d0e625dd9e92159a145a26dd68ef3b61fde6e.patch";

It may be force pushed, so please vendor this patch. https://github.com/NixOS/nixpkgs/tree/master/pkgs#patches
