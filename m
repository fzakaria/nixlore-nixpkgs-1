From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: add pam support on linux
Date: Mon, 20 Nov 2023 13:52:11 +0000
Message-ID: <267393.rc1399235740@nixpkgs.nixlore.dev>
In-Reply-To: <267393.patch.5841f51f88b7@nixpkgs.nixlore.dev>
References: <267393@nixpkgs.nixlore.dev> <267393.patch.5841f51f88b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267393#discussion_r1399235740
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
> @@ -96,7 +101,8 @@ let
>        ++ lib.optionals zstdEnabled [ "--with-zstd" ]
>        ++ lib.optionals gssSupport [ "--with-gssapi" ]
>        ++ lib.optionals stdenv'.hostPlatform.isRiscV [ "--disable-spinlocks" ]
> -      ++ lib.optionals jitSupport [ "--with-llvm" ];
> +      ++ lib.optionals jitSupport [ "--with-llvm" ]
> +      ++ lib.optionals pamSupport [ "--with-pam" ];

```suggestion
      ++ lib.optionals stdenv.isLinux [ "--with-pam" ];
```
