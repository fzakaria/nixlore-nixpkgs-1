From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluent-bit: link against Nix dependencies, fix Darwin builds, and add NixOS module
Date: Sun, 22 Dec 2024 16:07:19 +0000
Message-ID: <365493.rc1894981289@nixpkgs.nixlore.dev>
In-Reply-To: <365493.rc1894215349@nixpkgs.nixlore.dev>
References: <365493@nixpkgs.nixlore.dev> <365493.rc1894215349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365493#discussion_r1894981289
X-GitHub-Login: fpletz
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

If we can't fix the darwin build, just mark it as broken for now. Not sure how many people use this on darwin anyway.
