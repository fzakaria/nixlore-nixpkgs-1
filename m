From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextpnr: fix version display
Date: Thu, 03 Oct 2024 11:53:26 +0000
Message-ID: <346044.rc1786091676@nixpkgs.nixlore.dev>
In-Reply-To: <346044.patch.036e5f7a29b7@nixpkgs.nixlore.dev>
References: <346044@nixpkgs.nixlore.dev> <346044.patch.036e5f7a29b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346044#discussion_r1786091676
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nextpnr/package.nix b/pkgs/by-name/ne/nextpnr/package.nix
> @@ -47,8 +47,12 @@ stdenv.mkDerivation rec {
> [...]
>      ++ (lib.optional stdenv.cc.isClang llvmPackages.openmp);
>  
> -  cmakeFlags =
> -    [ "-DCURRENT_GIT_VERSION=${lib.substring 0 7 (lib.elemAt srcs 0).rev}"
> +  cmakeFlags = let
> +    # the specified version must always start with "nextpnr-", so add it if
> +    # missing (e.g. if the user overrides with a git hash)
> +    rev = (lib.elemAt srcs 0).rev;

```suggestion
    rev = main_src.rev;
```
Is there a reason why this seems to be unnecessarily complicated? To be fair, `(lib.elemAt srcs 0).rev` was also used before but it's both more verbose and also harder to read IMO.
