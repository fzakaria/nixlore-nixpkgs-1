From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rutabaga_gfx: fix building with llvm
Date: Sun, 02 Feb 2025 18:11:45 +0000
Message-ID: <376889.rc1938547469@nixpkgs.nixlore.dev>
In-Reply-To: <376889.rc1938474822@nixpkgs.nixlore.dev>
References: <376889@nixpkgs.nixlore.dev> <376889.rc1938474822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376889#discussion_r1938547469
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rutabaga_gfx/package.nix b/pkgs/by-name/ru/rutabaga_gfx/package.nix
> @@ -40,8 +40,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      decode = "base64 -d";
> +      hash = "sha256-RL9W2nU3bVuNu23eNOyY6Ne6Lm5xz8bBvTqvyskFSPc=";
> +    })
>    ];
>  
> +  preConfigure = lib.optionalString stdenv.hostPlatform.useLLVM ''
> +    export USE_CLANG=1
> +  '';

```nix
env = lib.optionalAttrs stdenv.hostPlatform.useLLVM {
  USE_CLANG = "1";
};
```
