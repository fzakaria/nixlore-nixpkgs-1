From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] virglrenderer: build on darwin
Date: Thu, 09 Jan 2025 18:13:18 +0000
Message-ID: <372430.rc1909252392@nixpkgs.nixlore.dev>
In-Reply-To: <372430.patch.7d88b09df75c@nixpkgs.nixlore.dev>
References: <372430@nixpkgs.nixlore.dev> <372430.patch.7d88b09df75c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372430#discussion_r1909252392
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/virglrenderer/package.nix b/pkgs/by-name/vi/virglrenderer/package.nix
> @@ -27,13 +27,17 @@ stdenv.mkDerivation rec {
> [...]
> +      libepoxy
> +      libX11
> +    ]
> +    ++ lib.optionals vaapiSupport [ libva ]
> +    ++ lib.optionals stdenv.hostPlatform.isLinux [
> +      libdrm
> +      libgbm
> +    ];

```suggestion
  buildInputs =
    [
      libepoxy
    ]
    ++ lib.optionals vaapiSupport [ libva ]
    ++ lib.optionals stdenv.hostPlatform.isLinux [
      libGLU
      libX11
      libdrm
      libgbm
    ];
```

No need for `libX11` as `epoxy/glx.h` doesn't exist on darwin; also for `libGLU`, as it maps to an Apple SDK framework which is now in stdenv.
