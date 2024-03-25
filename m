From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: improvements and overrideSDK rewrite
Date: Mon, 25 Mar 2024 16:21:18 +0000
Message-ID: <287609.rc1537866245@nixpkgs.nixlore.dev>
In-Reply-To: <287609.patch.f61e189ad369@nixpkgs.nixlore.dev>
References: <287609@nixpkgs.nixlore.dev> <287609.patch.f61e189ad369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287609#discussion_r1537866245
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/override-sdk.nix b/pkgs/stdenv/darwin/override-sdk.nix
> @@ -0,0 +1,412 @@
> [...]
> +    // lib.optionalAttrs platform.isDarwin { inherit (version) darwinMinVersion darwinSdkVersion; };
> +
> +  # Creates a stub package. Unchanged files from the original package are symlinked
> +  # into the package. The contents of `nix-support` are updated to reference any
> +  # replaced packages.
> +  #
> +  # Note: `env` is an attrset containing `outputs` and `dependencies`.
> +  # `dependncies` is a regex passed to sed and must be `passAsFile`.

```suggestion
  # `dependencies` is a regex passed to sed and must be `passAsFile`.
```
