From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbtools: fix build on latest Clang
Date: Wed, 29 Nov 2023 03:15:46 +0000
Message-ID: <269507.rc1408676246@nixpkgs.nixlore.dev>
In-Reply-To: <269507.patch.51cb86354998@nixpkgs.nixlore.dev>
References: <269507@nixpkgs.nixlore.dev> <269507.patch.51cb86354998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269507#discussion_r1408676246
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mdbtools/default.nix b/pkgs/tools/misc/mdbtools/default.nix
> @@ -16,6 +16,8 @@ stdenv.mkDerivation rec {
>  
>    configureFlags = [ "--disable-scrollkeeper" ];
>  
> +  NIX_CFLAGS_COMPILE = "-Wno-error";

```suggestion
  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=unused-but-set-variable";
```
