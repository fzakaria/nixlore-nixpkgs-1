From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib/types: add `record` (simplified submodule)
Date: Wed, 09 Apr 2025 12:06:05 +0000
Message-ID: <334680.rc2035225781@nixpkgs.nixlore.dev>
In-Reply-To: <334680.patch.694ea38b216c@nixpkgs.nixlore.dev>
References: <334680@nixpkgs.nixlore.dev> <334680.patch.694ea38b216c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334680#discussion_r2035225781
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fields.nix b/lib/fields.nix
> @@ -0,0 +1,33 @@
> [...]
> +      # String describing the field.
> +      description ? null,
> +      # Related packages used in the manual (see `genRelatedPackages` in ../nixos/lib/make-fields-doc/default.nix).
> +      relatedPackages ? null,
> +      # Option type, providing type-checking and value merging.
> +      type ? null,
> +      # Whether the field is for NixOS developers only.
> +      internal ? null,

```suggestion
```

I don't think we've ever made us of the difference between `internal` and `visible`, and `visible` is the more capable one, supporting `"shallow"`.
