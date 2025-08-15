From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rage: add mount feature
Date: Fri, 15 Aug 2025 10:25:06 +0000
Message-ID: <364725.rc2278757972@nixpkgs.nixlore.dev>
In-Reply-To: <364725.patch.9411f51a06af@nixpkgs.nixlore.dev>
References: <364725@nixpkgs.nixlore.dev> <364725.patch.9411f51a06af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364725#discussion_r2278757972
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rage/package.nix b/pkgs/by-name/ra/rage/package.nix
> @@ -20,13 +23,19 @@ rustPlatform.buildRustPackage rec {
> [...]
> +  ] ++ lib.lists.optional stdenv.hostPlatform.isUnix pkg-config;
> +
> +  buildInputs =
> +    lib.optionals stdenv.hostPlatform.isUnix [
> +      (if stdenv.hostPlatform.isDarwin then fuse else fuse3)
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      darwin.apple_sdk.frameworks.Foundation

```suggestion
      apple-sdk
```

Please use the apple sdk.
