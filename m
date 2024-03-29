From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: improvements and overrideSDK rewrite
Date: Fri, 29 Mar 2024 04:16:39 +0000
Message-ID: <287609.rc1544042581@nixpkgs.nixlore.dev>
In-Reply-To: <287609.rc1543007304@nixpkgs.nixlore.dev>
References: <287609@nixpkgs.nixlore.dev> <287609.rc1543007304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287609#discussion_r1544042581
X-GitHub-Login: reckenrode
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

I attempted to reword the comment to better explain what’s happening.
