From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] punes: migrate to by-name
Date: Mon, 28 Jul 2025 14:34:30 +0000
Message-ID: <425429.rc2236751414@nixpkgs.nixlore.dev>
In-Reply-To: <425429.rc2217891545@nixpkgs.nixlore.dev>
References: <425429@nixpkgs.nixlore.dev> <425429.rc2217891545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425429#discussion_r2236751414
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/punes-qt6/package.nix b/pkgs/by-name/pu/punes-qt6/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +      qt6Packages.qtsvg
> +    ];
> +
> +  # Enable Qt6 in CMake flags
> +  cmakeFlags = lib.subtractLists [ "-DENABLE_QT6_LIBS=OFF" ] (oldAttrs.cmakeFlags or [ ]) ++ [
> +    "-DENABLE_QT6_LIBS=ON"
> +  ];
> +})

Please address this still: All of the things you're `overrideAttrs`ing here are already handled now by just `override`ing `withQt6` to `true`.
