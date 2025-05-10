From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] poco: add checkPhase
Date: Sat, 10 May 2025 19:39:48 +0000
Message-ID: <390150.rc2083276077@nixpkgs.nixlore.dev>
In-Reply-To: <390150.rc2077991184@nixpkgs.nixlore.dev>
References: <390150@nixpkgs.nixlore.dev> <390150.rc2077991184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390150#discussion_r2083276077
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/poco/package.nix b/pkgs/by-name/po/poco/package.nix
> @@ -54,20 +54,45 @@ stdenv.mkDerivation rec {
> [...]
> +        name = "disable-included-pcre-if-pcre-is-linked-staticly";
> +        # this happens when building pkgsStatic.poco
> +        url = "https://patch-diff.githubusercontent.com/raw/pocoproject/poco/pull/4879.patch";
> +        hash = "sha256-VFWuRuf0GPYFp43WKI8utl+agP+7a5biLg7m64EMnVo=";
> +      })
> +    ]
> +    ++ lib.optional stdenv.hostPlatform.isDarwin ./disable-broken-tests-darwin.patch
> +    ++ lib.optional stdenv.hostPlatform.isLinux ./disable-broken-tests-linux.patch;

The brackets are explicit, it makes things easier to reason about, especially for newcomers in the nix language.
