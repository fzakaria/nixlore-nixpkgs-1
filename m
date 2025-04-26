From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lixPackageSets.{lix_2_93,git}: init
Date: Sat, 26 Apr 2025 18:02:07 +0000
Message-ID: <398141.rc2061521844@nixpkgs.nixlore.dev>
In-Reply-To: <398141.rc2061497392@nixpkgs.nixlore.dev>
References: <398141@nixpkgs.nixlore.dev> <398141.rc2061497392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398141#discussion_r2061521844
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

ah that's a little bit silly of us since we probably should just use PyYAML instead which we already depend on but oh well.
