From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zola: 0.17.2 -> 0.18.0
Date: Tue, 26 Dec 2023 23:22:48 +0000
Message-ID: <276411.rc1436642458@nixpkgs.nixlore.dev>
In-Reply-To: <276411.patch.e8cfe721c7c8@nixpkgs.nixlore.dev>
References: <276411@nixpkgs.nixlore.dev> <276411.patch.e8cfe721c7c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276411#discussion_r1436642458
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zola/package.nix b/pkgs/by-name/zo/zola/package.nix
> @@ -1,51 +1,37 @@
> [...]
>    buildInputs = [
> -    openssl
>      oniguruma
> -    libsass
>    ] ++ lib.optionals stdenv.isDarwin [
> -    CoreServices
> +    darwin.apple_sdk.frameworks.CoreServices
>    ];

There's a new library required.
```
  ] ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
    CoreServices SystemConfiguration
  ]);
```
