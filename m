From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openroad: fix darwin build
Date: Fri, 28 Mar 2025 10:47:48 +0000
Message-ID: <393302.rc2018394913@nixpkgs.nixlore.dev>
In-Reply-To: <393302.patch.d4d6cb6d6cff@nixpkgs.nixlore.dev>
References: <393302@nixpkgs.nixlore.dev> <393302.patch.d4d6cb6d6cff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393302#discussion_r2018394913
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/openroad/default.nix b/pkgs/applications/science/electronics/openroad/default.nix
> @@ -91,32 +93,36 @@ mkDerivation rec {
> [...]
> +      "-DABC_SKIP_TESTS=ON" # it attempts to download gtest
> +      "-DUSE_SYSTEM_OPENSTA=OFF"
> +      "-DOPENROAD_VERSION=${version}_${src.rev}"
> +      "-DCMAKE_RULE_MESSAGES=OFF"
> +      "-DTCL_HEADER=${tcl}/include/tcl.h"
> +      "-DTCL_LIBRARY=${tcl}/lib/libtcl${stdenv.hostPlatform.extensions.sharedLibrary}"
> +    ]
> +    ++ lib.optionals stdenv.isDarwin [

```suggestion
    ++ lib.optionals stdenv.hostPlatform.isDarwin [
```

LGTM otherwise.
