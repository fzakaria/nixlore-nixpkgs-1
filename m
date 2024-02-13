From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ldso: avoid instance of nixpkgs
Date: Tue, 13 Feb 2024 12:33:32 +0000
Message-ID: <288509.rc1487771421@nixpkgs.nixlore.dev>
In-Reply-To: <288509.patch.a6deda408f42@nixpkgs.nixlore.dev>
References: <288509@nixpkgs.nixlore.dev> <288509.patch.a6deda408f42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288509#discussion_r1487771421
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/ldso.nix b/nixos/modules/config/ldso.nix
> @@ -6,9 +6,9 @@ let
> [...]
>    ldsoBasename = builtins.unsafeDiscardStringContext (last (splitString "/" pkgs.stdenv.cc.bintools.dynamicLinker));
>  
> -  pkgs32 = pkgs.pkgsi686Linux;
> -  libDir32 = pkgs32.stdenv.hostPlatform.libDir;
> -  ldsoBasename32 = builtins.unsafeDiscardStringContext (last (splitString "/" pkgs32.stdenv.cc.bintools.dynamicLinker));
> +  # Hard-code to avoid creating another instance of nixpkgs.
> +  libDir32 = "/lib";
> +  ldsoBasename32 = "ld-linux.so.2";

```suggestion
  # Hard-code to avoid creating another instance of nixpkgs. Also avoids eval errors in some cases.
  libDir32 = "lib"; # pkgs.pkgsi686Linux.stdenv.hostPlatform.libDir
  ldsoBasename32 = "ld-linux.so.2"; # last (splitString "/" pkgs.pkgsi686Linux.stdenv.cc.bintools.dynamicLinker)
```
Note that `libDir` doesn't contain the leading `/`.
