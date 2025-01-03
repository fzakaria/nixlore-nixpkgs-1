From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: unpin apple-sdk_11
Date: Fri, 03 Jan 2025 02:16:26 +0000
Message-ID: <370445.rc1901421328@nixpkgs.nixlore.dev>
In-Reply-To: <370445.r2528483508@nixpkgs.nixlore.dev>
References: <370445@nixpkgs.nixlore.dev> <370445.r2528483508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370445#discussion_r1901421328
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitoxide/default.nix b/pkgs/applications/version-management/gitoxide/default.nix
> @@ -36,7 +35,7 @@ rustPlatform.buildRustPackage rec {
>      installShellFiles
>    ];
>  
> -  buildInputs = [ curl ] ++ (if stdenv.hostPlatform.isDarwin then [ apple-sdk_11 ] else [ openssl ]);
> +  buildInputs = [ curl ] ++ lib.optionals stdenv.hostPlatform.isLinux [ openssl ];

```suggestion
  buildInputs = [ curl ] ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ openssl ];
```
there is *bsd too.
