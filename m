From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: improvements and overrideSDK rewrite
Date: Thu, 28 Mar 2024 13:43:19 +0000
Message-ID: <287609.rc1543007304@nixpkgs.nixlore.dev>
In-Reply-To: <287609.patch.f61e189ad369@nixpkgs.nixlore.dev>
References: <287609@nixpkgs.nixlore.dev> <287609.patch.f61e189ad369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287609#discussion_r1543007304
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/override-sdk.nix b/pkgs/stdenv/darwin/override-sdk.nix
> @@ -0,0 +1,417 @@
> [...]
> +    mapping:
> +    map (output: {
> +      name = builtins.unsafeDiscardStringContext (lib.getOutput output mapping.original);
> +      value = lib.getOutput output mapping.replacement;
> +    }) mapping.original.outputs;
> +
> +  # Produces a list of mappings from an SDK path specified by `attr` in the given
> +  # package set and SDK version.

```suggestion
  # Produces a list of mappings for an SDK path specified by `attr` from the given
  # package set to the given SDK.
```

I'll leave the rewording up to you but the comment isn't really clear on what is mapped to what IMO.
