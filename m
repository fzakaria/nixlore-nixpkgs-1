From: "Sicheng-Pan" <Sicheng-Pan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] kdePackages.wallpaper-engine-plugin: init at 0.5.5-unstable-2024-06-16
Date: Tue, 28 Jan 2025 06:48:22 +0000
Message-ID: <334984.rc1931617202@nixpkgs.nixlore.dev>
In-Reply-To: <334984.rc1930495034@nixpkgs.nixlore.dev>
References: <334984@nixpkgs.nixlore.dev> <334984.rc1930495034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334984#discussion_r1931617202
X-GitHub-Login: Sicheng-Pan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/third-party/wallpaper-engine-plugin/default.nix b/pkgs/kde/third-party/wallpaper-engine-plugin/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    fetchSubmodules = true;
> +  };
> +
> +  patches = [ ./nix-plugin.patch ];
> +
> +  extraNativeBuildInputs = [ kpackage pkg-config ];
> +
> +  extraBuildInputs = [ extra-cmake-modules libplasma lz4 mpv ];

Something in `extraBuildInputs` leaks a python version that takes precedence in `$PATH`. I've put the python in `extraNativeBuildInputs`, where the included bins seems to have higher priority in `$PATH`.
