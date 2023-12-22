From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soci: fix darwin build
Date: Fri, 22 Dec 2023 02:39:23 +0000
Message-ID: <275884.rc1434662987@nixpkgs.nixlore.dev>
In-Reply-To: <275884.patch.c1a504fbdb0f@nixpkgs.nixlore.dev>
References: <275884@nixpkgs.nixlore.dev> <275884.patch.c1a504fbdb0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275884#discussion_r1434662987
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/soci/default.nix b/pkgs/development/libraries/soci/default.nix
> @@ -29,7 +30,13 @@ stdenv.mkDerivation rec {
> [...]
> -  nativeBuildInputs = [ cmake ];
> +  nativeBuildInputs = [
> +    cmake
> +  ] ++ lib.optionals stdenv.isDarwin (
> +    (with darwin.apple_sdk_11_0.frameworks; [
> +      Kerberos
> +    ])
> +  );

```suggestion
  ] ++ lib.optionals stdenv.isDarwin [
    darwin.apple_sdk_11_0.frameworks.Kerberos
  ];
```

https://nix.dev/guides/best-practices#with-scopes
