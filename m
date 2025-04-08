From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quesoglc: unbreak, modernize
Date: Tue, 08 Apr 2025 11:35:03 +0000
Message-ID: <396967.rc2032997707@nixpkgs.nixlore.dev>
In-Reply-To: <396967.patch.b4d398b40907@nixpkgs.nixlore.dev>
References: <396967@nixpkgs.nixlore.dev> <396967.patch.b4d398b40907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396967#discussion_r2032997707
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quesoglc/package.nix b/pkgs/by-name/qu/quesoglc/package.nix
> @@ -26,8 +28,11 @@ stdenv.mkDerivation rec {
>      fribidi
>      libX11
>    ];
> +
> +  env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";

```suggestion
  # required for cross builds
  configureFlags = [
    "ac_cv_func_malloc_0_nonnull=yes"
    "ac_cv_func_realloc_0_nonnull=yes"
    "ac_cv_func_memcmp_working=yes"
  ];

  # unbreak build on GCC 14
  env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
```
Could fix cross builds while we are here.
