From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluent-bit: link against Nix dependencies, fix Darwin builds, and add NixOS module
Date: Mon, 23 Dec 2024 18:28:26 +0000
Message-ID: <365493.rc1896020455@nixpkgs.nixlore.dev>
In-Reply-To: <365493.rc1894215349@nixpkgs.nixlore.dev>
References: <365493@nixpkgs.nixlore.dev> <365493.rc1894215349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365493#discussion_r1896020455
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluent-bit/package.nix b/pkgs/by-name/fl/fluent-bit/package.nix
> @@ -19,13 +22,18 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    rev = "v${finalAttrs.version}";
> +    rev = "refs/tags/v${finalAttrs.version}";
>      hash = "sha256-BnrULjcWVBAOHfxlmd1RTQ8gfwlfZcwrUyLU27/9Z3M=";
>    };
>  
> -  # optional only to avoid linux rebuild
> +  # Optional only to avoid Linux rebuild.
>    patches = lib.optionals stdenv.hostPlatform.isDarwin [ ./macos-11-sdk-compat.patch ];

Weird, `x86_64-darwin` passed this time so I guess the 3.2.3 bump fixed something with `x86_64-darwin` that was broken in the 3.2.2 Nixpkgs revision or upstream source.

https://logs.ofborg.org/?key=nixos/nixpkgs.365493&attempt_id=9ce4757a-3f60-4e82-a1f4-4ba270aea27b

Looks like Clang changed from 16.0.6 to 19.1.5 with the rebase to get the updated fluent-bit version, though that was before staging-next was merged into master so maybe `apple-sdk` was updated on master before that.
