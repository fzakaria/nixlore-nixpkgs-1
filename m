From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] taskflow: fix cross build
Date: Sat, 19 Apr 2025 05:23:11 +0000
Message-ID: <399081.rc2051396315@nixpkgs.nixlore.dev>
In-Reply-To: <399081.patch.9851dda36095@nixpkgs.nixlore.dev>
References: <399081@nixpkgs.nixlore.dev> <399081.patch.9851dda36095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399081#discussion_r2051396315
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taskflow/package.nix b/pkgs/by-name/ta/taskflow/package.nix
> @@ -35,6 +35,11 @@ stdenv.mkDerivation rec {
>      cmake
>    ];
>  
> +  cmakeFlags = [
> +    # building the tests implies running them in the buildPhase
> +    (lib.cmakeBool "TF_BUILD_TESTS" (stdenv.buildPlatform.canExecute stdenv.hostPlatform))

```suggestion
    (lib.cmakeBool "TF_BUILD_TESTS" finalAttrs.finalPackage.doCheck)
```

where `finalAttrs` comes from changing the derivation to be `stdenv.mkDerivation (finalAttrs: { ... })` instead of `stdenv.mkDerivation rec { ... }`

aside from that, everything builds & looks fine 👍
