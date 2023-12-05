From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/65] default-gcc-version: 12 -> 13 if !isDarwin && !isAarch64
Date: Tue, 05 Dec 2023 08:10:21 +0000
Message-ID: <268097.rc1415086886@nixpkgs.nixlore.dev>
In-Reply-To: <268097.patch.e46ececd8f90@nixpkgs.nixlore.dev>
References: <268097@nixpkgs.nixlore.dev> <268097.patch.e46ececd8f90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268097#discussion_r1415086886
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/5/default.nix b/pkgs/development/rocm-modules/5/default.nix
> @@ -10,11 +10,15 @@
> [...]
> +, default-gcc-version
>  }:
>  
>  let
>    rocmUpdateScript = callPackage ./update.nix { };
>  in rec {
> +
> +  __attrsFailEvaluation = default-gcc-version == 13;

Should we still be doing this if we're including bee20868efd25a3edce1f97d7d0fc68969864195 and c1c5fa671f584daaf7690e465b04af48edafc7fb?
AFAIK this will still fail to evaluate since the default gcc version will be 13 regardless of the package-specific stdenv changes.
