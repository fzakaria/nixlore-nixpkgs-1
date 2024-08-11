From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo-cli: init at 0.1.1
Date: Sun, 11 Aug 2024 12:03:11 +0000
Message-ID: <333198.rc1712972240@nixpkgs.nixlore.dev>
In-Reply-To: <333198.patch.a4433af2c3d1@nixpkgs.nixlore.dev>
References: <333198@nixpkgs.nixlore.dev> <333198.patch.a4433af2c3d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333198#discussion_r1712972240
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/forgejo-cli/package.nix b/pkgs/by-name/fo/forgejo-cli/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [
> +    libgit2
> +    oniguruma
> +    openssl
> +    zlib
> +  ] ++ lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Security ];

In order to successfully build on darwin the following `buildInputs` are needed:
```suggestion
  ] ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
    Security
    SystemConfiguration
  ]);
```
