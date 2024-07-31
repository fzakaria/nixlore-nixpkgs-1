From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages: improve gcc compatibility
Date: Wed, 31 Jul 2024 02:46:24 +0000
Message-ID: <330316.rc1697822079@nixpkgs.nixlore.dev>
In-Reply-To: <330316.patch.019d0919383f@nixpkgs.nixlore.dev>
References: <330316@nixpkgs.nixlore.dev> <330316.patch.019d0919383f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330316#discussion_r1697822079
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
> @@ -436,10 +436,16 @@ let
> [...]
>                && stdenv.targetPlatform.useLLVM or false
>              ) "-lunwind"
> -            ++ lib.optional stdenv.targetPlatform.isWasm "-fno-exceptions";
> +            ++ lib.optional stdenv.targetPlatform.isWasm "-fno-exceptions"
> +            ++ lib.optional (lib.versionAtLeast metadata.release_version "17") [
> +              "-Wno-unused-function"
> +              "-Wno-unused-private-field"
> +              "-Wno-implicit-function-declaration"

```suggestion
              "-Wno-error=unused-function"
              "-Wno-error=unused-private-field"
```
Per-recommendation below.
