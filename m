From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xvidcore: fix build for FreeBSD
Date: Thu, 06 Mar 2025 21:13:59 +0000
Message-ID: <387697.rc1984059292@nixpkgs.nixlore.dev>
In-Reply-To: <387697.patch.aad641c836d7@nixpkgs.nixlore.dev>
References: <387697@nixpkgs.nixlore.dev> <387697.patch.aad641c836d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387697#discussion_r1984059292
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xv/xvidcore/package.nix b/pkgs/by-name/xv/xvidcore/package.nix
> @@ -31,7 +31,12 @@ stdenv.mkDerivation rec {
>      [ ]
>      # Undocumented darwin hack (assembly is probably disabled due to an
>      # issue with nasm, however yasm is now used)
> -    ++ lib.optional stdenv.hostPlatform.isDarwin "--enable-macosx_module --disable-assembly";
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      "--enable-macosx_module"
> +    ]
> +    ++ lib.optional (stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isFreeBSD) [

```suggestion
    ++ lib.optionals (stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isFreeBSD) [
```
