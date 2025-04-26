From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lixPackageSets.{lix_2_93,git}: init
Date: Sat, 26 Apr 2025 17:20:54 +0000
Message-ID: <398141.rc2061497392@nixpkgs.nixlore.dev>
In-Reply-To: <398141.patch.cf78bf6851f0@nixpkgs.nixlore.dev>
References: <398141@nixpkgs.nixlore.dev> <398141.patch.cf78bf6851f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398141#discussion_r2061497392
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/common-lix.nix b/pkgs/tools/package-management/lix/common-lix.nix
> @@ -161,6 +169,8 @@ stdenv.mkDerivation (finalAttrs: {
>        mdbook-linkcheck
>        doxygen
>      ]
> +    ++ lib.optionals (hasDtraceSupport && withDtrace) [ systemtap ]
> +    ++ lib.optionals parseToYAML [ yq ]

huh, can you remind me why we depend on yq? i actually don't remember how that got in there.
