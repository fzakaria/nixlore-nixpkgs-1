From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve comments on `haskellPackages` for static builds
Date: Wed, 25 Sep 2024 22:27:24 +0000
Message-ID: <320086.rc1776059794@nixpkgs.nixlore.dev>
In-Reply-To: <320086.patch.b7e5a1c92bd4@nixpkgs.nixlore.dev>
References: <320086@nixpkgs.nixlore.dev> <320086.patch.b7e5a1c92bd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320086#discussion_r1776059794
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15877,9 +15877,21 @@ with pkgs;
> [...]
> +    # However, `native-bignum` is the better default for static builds
> +    # since it allows for the static binaries to be distributed independently of Nix
> +    # (so the relinking requirement wouldn't be fulfilled necessarily).
> +    #
> +    # Static builds use older `ghc94` because:
> +    # * Originally because GHC 9.6 rts could not be built statically with hadrian.
> +    #   That was fixed in https://github.com/NixOS/nixpkgs/pull/317175
> +    # * It now needs to be checked whether `ghc96` can be used.

GHC 9.6 at least suffers from the same issue as 9.8. With the compilation issue gone we would  upgrade 9.6 except it would regress our ability to do TemplateHaskell which was working in previous NixOS releases.
