From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib/types: add `record` (simplified submodule)
Date: Wed, 09 Apr 2025 12:24:45 +0000
Message-ID: <334680.rc2035256638@nixpkgs.nixlore.dev>
In-Reply-To: <334680.patch.694ea38b216c@nixpkgs.nixlore.dev>
References: <334680@nixpkgs.nixlore.dev> <334680.patch.694ea38b216c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334680#discussion_r2035256638
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fields.nix b/lib/fields.nix
> @@ -0,0 +1,33 @@
> [...]
> +      # Textual representation of the default, for the manual.
> +      defaultText ? null,
> +      # Example value used in the manual.
> +      example ? null,
> +      # String describing the field.
> +      description ? null,
> +      # Related packages used in the manual (see `genRelatedPackages` in ../nixos/lib/make-fields-doc/default.nix).
> +      relatedPackages ? null,

thought:
These could be bundled into a single `meta` attribute, and that might further improve performance by virtue of not being turned into values during non-docs evaluation.
I don't know how significant that is, and it may make `mkField` annoying to use, typing more and being dissimilar from `mkOption`.
Also the performance improvement could be inverted when any of the attrs inside of `meta` were to somehow become part of the main evaluation later (unlikely?).
