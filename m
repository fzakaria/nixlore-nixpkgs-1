From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feather: init at 2.5.2
Date: Sun, 05 Nov 2023 22:45:56 +0000
Message-ID: <265694.rc1382664876@nixpkgs.nixlore.dev>
In-Reply-To: <265694.patch.1e0e27fbba0d@nixpkgs.nixlore.dev>
References: <265694@nixpkgs.nixlore.dev> <265694.patch.1e0e27fbba0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265694#discussion_r1382664876
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/feather/package.nix b/pkgs/by-name/fe/feather/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +    "-DTOR_DIR=${tor}/bin"
> +    "-DTOR_VERSION=${tor.version}"
> +  ];
> +
> +  qtWrapperArgs = with qt6; [
> +    "--set QT_PLUGIN_PATH ${qtwayland}/${qtbase.qtPluginPrefix}"
> +    "--set QT_QPA_PLATFORM_PLUGIN_PATH ${qtwayland}/${qtbase.qtPluginPrefix}/platforms"
> +  ];

If you add `qtwayland` to `buildInputs`, it should automatically add some wrapper flags (at least for `QT_PLUGIN_PATH`). Haven't tested it yet (my Wayland hardware is very weak, rebuilding will take awhile) but is that not enough?

Also, these should likely be `--prefix` rather than `--set`.
