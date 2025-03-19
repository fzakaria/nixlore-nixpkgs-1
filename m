From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beets-unstable: 2024-12-02 -> 2025-03-12
Date: Wed, 19 Mar 2025 11:43:29 +0000
Message-ID: <390984.rc2003134848@nixpkgs.nixlore.dev>
In-Reply-To: <390984.patch.25b6ffb800c1@nixpkgs.nixlore.dev>
References: <390984@nixpkgs.nixlore.dev> <390984.patch.25b6ffb800c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390984#discussion_r2003134848
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/default.nix b/pkgs/tools/audio/beets/default.nix
> @@ -27,6 +27,17 @@ let
> [...]
> +      # PR: https://github.com/beetbox/beets/pull/5650
> +      name = "fix-im-backend";
> +      url = "https://github.com/beetbox/beets/commit/1f938674015ee71431fe9bd97c2214f58473efd2.patch";
> +      hash = "sha256-koCYeiUhk1ifo6CptOSu3p7Nz0FFUeiuArTknM/tpVQ=";
> +      excludes = [
> +        "docs/changelog.rst"
> +      ];
> +    })

Adding this at the top, would help making the stable `beets` derivation not change at all, since the order of patches makes the Nix compute a different output hash for a derivation.
