From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] build-support/go: support `finalAttrs` through `lib.extendMkDerivation`
Date: Sun, 16 Mar 2025 15:17:30 +0000
Message-ID: <390220.rc1997641610@nixpkgs.nixlore.dev>
In-Reply-To: <390220.patch.fa65f09a8fc4@nixpkgs.nixlore.dev>
References: <390220@nixpkgs.nixlore.dev> <390220.patch.fa65f09a8fc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390220#discussion_r1997641610
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
> @@ -10,322 +16,375 @@ lib.extendMkDerivation {
> [...]
> +      disallowedReferences = lib.optional (!allowGoReference) go;
> +
> +      passthru = {
> +        inherit go;
> +        # Canonicallize `overrideModAttrs` as an attribute overlay.
> +        # `passthru.overrideModAttrs` will be overridden
> +        # when users want to override `goModules`.
> +        overrideModAttrs = lib.toExtension overrideModAttrs;

I wonder how this interacts with everything now.
