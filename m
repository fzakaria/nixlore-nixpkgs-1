From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vulkan-hdr-layer-kwin6: init at 0-unstable-2024-10-19
Date: Tue, 05 Nov 2024 12:50:13 +0000
Message-ID: <345805.rc1829298673@nixpkgs.nixlore.dev>
In-Reply-To: <345805.patch.f28124f58a6d@nixpkgs.nixlore.dev>
References: <345805@nixpkgs.nixlore.dev> <345805.patch.f28124f58a6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345805#discussion_r1829298673
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vu/vulkan-hdr-layer-kwin6/package.nix b/pkgs/by-name/vu/vulkan-hdr-layer-kwin6/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  buildInputs = [
> +    vulkan-headers
> +    vulkan-loader
> +    libX11
> +    wayland-scanner
> +    wayland
> +  ];

```suggestion
  depsBuildBuild = [ pkg-config ];

  nativeBuildInputs = [
    meson
    ninja
    pkg-config
    cmake
    wayland-scanner
  ];

  buildInputs = [
    vulkan-headers
    vulkan-loader
    libX11
    wayland
  ];

  strictDeps = true;
```
Fixes cross-compiling
