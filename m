From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mapnik: unstable-2023-11-28 -> 4.0.0
Date: Mon, 17 Jun 2024 16:09:19 +0000
Message-ID: <304866.rc1643064476@nixpkgs.nixlore.dev>
In-Reply-To: <304866.patch.425aa3c3d191@nixpkgs.nixlore.dev>
References: <304866@nixpkgs.nixlore.dev> <304866.patch.425aa3c3d191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304866#discussion_r1643064476
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mapnik/default.nix b/pkgs/development/libraries/mapnik/default.nix
> @@ -83,21 +86,32 @@ stdenv.mkDerivation rec {
> [...]
> +    (lib.cmakeBool "BUILD_DEMO_CPP" false)
> +    ## Would require QT otherwise.
> +    (lib.cmakeBool "BUILD_DEMO_VIEWER" false)
> +    # Use 'protozero' package.
> +    (lib.cmakeBool "USE_EXTERNAL_MAPBOX_PROTOZERO" true)
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    # macOS builds fail when using memory mapped file cache.
> +    (lib.cmakeBool "USE_MEMORY_MAPPED_FILE" false)

```suggestion
    # macOS builds fail when using memory mapped file cache.
    (lib.cmakeBool "USE_MEMORY_MAPPED_FILE" (!stdenv.isDarwin))
```
