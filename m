From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] flac: don't depend on pandoc for riscv64
Date: Wed, 30 Apr 2025 10:27:45 +0000
Message-ID: <399447.rc2068392634@nixpkgs.nixlore.dev>
In-Reply-To: <399447.patch.4624b24efb1c@nixpkgs.nixlore.dev>
References: <399447@nixpkgs.nixlore.dev> <399447.patch.4624b24efb1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399447#discussion_r2068392634
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flac/package.nix b/pkgs/by-name/fl/flac/package.nix
> @@ -11,7 +11,9 @@
>    stdenv,
>    versionCheckHook,
>  }:
> -
> +let
> +  enableManpages = !stdenv.buildPlatform.isRiscV64 && stdenv.buildPlatform.system != "loongarch64-linux";

```suggestion
  enableManpages = !stdenv.buildPlatform.isRiscV64 && stdenv.buildPlatform.isLoongArch64;
```

Or probably `enableManpages ? !stdenv.buildPlatform.isRiscV64 && stdenv.buildPlatform.isLoongArch64,` so that one can override it?
