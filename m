From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sioyek: 2.0.0 -> 2.0.0-unstable-2024-09-29
Date: Sun, 06 Oct 2024 11:31:42 +0000
Message-ID: <283813.rc1789042126@nixpkgs.nixlore.dev>
In-Reply-To: <283813.patch.9ed5dad1e514@nixpkgs.nixlore.dev>
References: <283813@nixpkgs.nixlore.dev> <283813.patch.9ed5dad1e514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283813#discussion_r1789042126
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sioyek/package.nix b/pkgs/by-name/si/sioyek/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +    qt6.wrapQtAppsHook
> +  ];
> +
> +  qmakeFlags = lib.optionals stdenv.hostPlatform.isDarwin [ "CONFIG+=non_portable" ];
> +
> +  postPatch = ''
> +    substituteInPlace pdf_viewer_build_config.pro \
> +      --replace "-lmupdf-threads" "-lgumbo -lharfbuzz -lfreetype -ljbig2dec -ljpeg -lopenjp2" \

We should use --replace-fail now
