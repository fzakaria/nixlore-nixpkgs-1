From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Avoid top-level `with` in `pkgs/build-support`
Date: Sat, 16 Mar 2024 15:13:13 +0000
Message-ID: <295946.rc1527187174@nixpkgs.nixlore.dev>
In-Reply-To: <295946.patch.cd709ed8b62c@nixpkgs.nixlore.dev>
References: <295946@nixpkgs.nixlore.dev> <295946.patch.cd709ed8b62c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295946#discussion_r1527187174
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/coq/default.nix b/pkgs/build-support/coq/default.nix
> @@ -1,10 +1,33 @@
>  { lib, stdenv, coqPackages, coq, which, fetchzip }@args:
> -let lib = import ./extra-lib.nix {inherit (args) lib;}; in
> -with builtins; with lib;
> +
>  let
> +  lib = import ./extra-lib.nix {
> +    inherit (args) lib;

Ew, that's bound to confuse everyone but Coq'ers. Why not:

```suggestion
  extra-lib = import ./extra-lib.nix {
    inherit (args) lib;
```

And then explicitly inherit from `extra-lib` below? That's exactly what this general sort of change allows now.
