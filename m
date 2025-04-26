From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lixPackageSets.{lix_2_93,git}: init
Date: Sat, 26 Apr 2025 17:34:17 +0000
Message-ID: <398141.rc2061501065@nixpkgs.nixlore.dev>
In-Reply-To: <398141.rc2061497392@nixpkgs.nixlore.dev>
References: <398141@nixpkgs.nixlore.dev> <398141.rc2061497392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398141#discussion_r2061501065
X-GitHub-Login: alois31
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

The dependency was introduced in https://gerrit.lix.systems/c/lix/+/2190 for some parser tests so that the output is more readable.
