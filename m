From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Seadrive
Date: Mon, 22 Apr 2024 23:07:18 +0000
Message-ID: <303872.rc1575447745@nixpkgs.nixlore.dev>
In-Reply-To: <303872.patch.8137426e80d3@nixpkgs.nixlore.dev>
References: <303872@nixpkgs.nixlore.dev> <303872.patch.8137426e80d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303872#discussion_r1575447745
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seadrive-gui/package.nix b/pkgs/by-name/se/seadrive-gui/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    qt5.qttools
> +    extra-cmake-modules
> +  ];
> +  buildInputs = [
> +    libsepol
> +    seadrive-fuse
> +    qt5.qtwebengine
> +  ] ++ seadrive-fuse.buildInputs;

Is this semantically correct, i.e. if seadrive-gui needs seadrive-fuse in `PATH`, will it really always need the same buildInputs/libraries?
