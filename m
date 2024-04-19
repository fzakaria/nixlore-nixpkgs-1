From: "davidkna" <davidkna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpv: 0.37.0 -> 0.38.0
Date: Fri, 19 Apr 2024 15:45:35 +0000
Message-ID: <304349.rc1572573313@nixpkgs.nixlore.dev>
In-Reply-To: <304349.patch.6ee4b2de1a5c@nixpkgs.nixlore.dev>
References: <304349@nixpkgs.nixlore.dev> <304349.patch.6ee4b2de1a5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304349#discussion_r1572573313
X-GitHub-Login: davidkna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
> @@ -154,18 +160,22 @@ in stdenv'.mkDerivation (finalAttrs: {
> [...]
> +    wayland-scanner
> +  ]
> +  ++ lib.optionals swiftSupport [
> +    swift
> +  ]
> +  ++ lib.optionals stdenv.isDarwin [
> +    xcbuild.xcrun
> +  ];

`darwin.sigtool` is required again without the patch. It was forwarded via `inherit (darwin) sigtool;` in `all-packages.nix`:
```suggestion
  ++ lib.optionals stdenv.isDarwin [
    sigtool
    xcbuild.xcrun
  ];
```
