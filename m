From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubihsm-shell: fix linking to pcsclite.h
Date: Mon, 12 Aug 2024 20:11:04 +0000
Message-ID: <334216.rc1714314170@nixpkgs.nixlore.dev>
In-Reply-To: <334216.patch.403a85adaa46@nixpkgs.nixlore.dev>
References: <334216@nixpkgs.nixlore.dev> <334216.patch.403a85adaa46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334216#discussion_r1714314170
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/yubihsm-shell/default.nix b/pkgs/tools/security/yubihsm-shell/default.nix
> @@ -48,12 +48,17 @@ stdenv.mkDerivation rec {
> [...]
>      darwin.apple_sdk.frameworks.PCSC
>      libiconv
>    ];
>  
> +  buildPhase = lib.optional stdenv.isLinux ''
> +    NIX_CFLAGS_COMPILE="$(pkg-config --cflags libpcsclite) $NIX_CFLAGS_COMPILE"
> +    runHook buildPhase
> +  '';

```suggestion
  buildPhase = lib.optionalString stdenv.isLinux ''
    runHook preBuild
    NIX_CFLAGS_COMPILE="$(pkg-config --cflags libpcsclite) $NIX_CFLAGS_COMPILE"
    runHook postBuild
  '';
```
