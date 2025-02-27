From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] magma: 2.7.2 -> 2.9.0
Date: Thu, 27 Feb 2025 22:07:10 +0000
Message-ID: <382904.rc1974402580@nixpkgs.nixlore.dev>
In-Reply-To: <382904.rc1974401033@nixpkgs.nixlore.dev>
References: <382904@nixpkgs.nixlore.dev> <382904.rc1974401033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382904#discussion_r1974402580
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/magma/generic.nix b/pkgs/development/libraries/science/math/magma/generic.nix
> @@ -115,14 +117,26 @@ stdenv.mkDerivation {
>      "test"
>    ];
>  
> +  patches = lib.optionals (version == "2.9.0") [

Adding this cmakeFlag and ditching the patch should work for now.

```nix
(strings.cmakeFeature "ROCM_CORE" "${effectiveRocmPackages.clr}")
```

If the PR against magma gets merged we can remove that line after the next release.
