From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meshlab-unstable: init at 2023.12-unstable-2025-02-21
Date: Tue, 11 Mar 2025 00:06:21 +0000
Message-ID: <386161.rc1988175274@nixpkgs.nixlore.dev>
In-Reply-To: <386161.patch.f05aaf6533c2@nixpkgs.nixlore.dev>
References: <386161@nixpkgs.nixlore.dev> <386161.patch.f05aaf6533c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386161#discussion_r1988175274
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/meshlab-unstable/default.nix b/pkgs/applications/graphics/meshlab-unstable/default.nix
> @@ -0,0 +1,127 @@
> [...]
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  preConfigure = ''
> +    mkdir src/external/downloads
> +    cp -r --no-preserve=mode,ownership ${lib3mf-src} src/external/downloads/lib3mf-2.3.2
> +
> +    substituteAll ${../meshlab/meshlab.desktop} resources/linux/meshlab.desktop

Instead of `../`, which will fail a future by-name migration, please either 1) copy the file here, 2) use `makeDesktopItem`, or 3) expose the original file in `passthru` of `meshlab` and refer to it here
