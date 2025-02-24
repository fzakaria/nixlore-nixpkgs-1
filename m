From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waywall: init at 0-unstable-2025-02-07
Date: Mon, 24 Feb 2025 10:21:08 +0000
Message-ID: <380318.rc1967356489@nixpkgs.nixlore.dev>
In-Reply-To: <380318.patch.6d3b92dbaca2@nixpkgs.nixlore.dev>
References: <380318@nixpkgs.nixlore.dev> <380318.patch.6d3b92dbaca2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380318#discussion_r1967356489
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waywall/package.nix b/pkgs/by-name/wa/waywall/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    ninja
> +    pkg-config
> +    wayland-protocols
> +    wayland-scanner
> +  ];
> +
> +  buildInputs = [
> +    egl-wayland

Upstream requires `wayland-egl` which is provided by the `wayland` package.

`egl-wayland` is actually NVIDIA's implementation of EGLStreams (see https://github.com/NVIDIA/egl-wayland/)

Please remove this.
