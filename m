From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Avoid top-level `with` in `pkgs/build-support`
Date: Sat, 16 Mar 2024 15:16:25 +0000
Message-ID: <295946.rc1527187581@nixpkgs.nixlore.dev>
In-Reply-To: <295946.patch.ba3063b2d0b5@nixpkgs.nixlore.dev>
References: <295946@nixpkgs.nixlore.dev> <295946.patch.ba3063b2d0b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295946#discussion_r1527187581
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/coq/meta-fetch/default.nix b/pkgs/build-support/coq/meta-fetch/default.nix
> @@ -1,8 +1,33 @@
>  { lib, stdenv, fetchzip }@args:
> -let lib' = lib; in
> -let lib = import ../extra-lib.nix {lib = lib';}; in
> -with builtins; with lib;
> +
>  let
> +  lib = import ../extra-lib.nix {

Possibly, as above.

```suggestion
  extra-lib = import ../extra-lib.nix {
```
