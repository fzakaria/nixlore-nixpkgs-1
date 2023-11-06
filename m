From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feather: init at 2.5.2
Date: Mon, 06 Nov 2023 09:55:14 +0000
Message-ID: <265694.rc1383038558@nixpkgs.nixlore.dev>
In-Reply-To: <265694.rc1382664876@nixpkgs.nixlore.dev>
References: <265694@nixpkgs.nixlore.dev> <265694.rc1382664876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265694#discussion_r1383038558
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

Build is now done. Adding `qtwayland` to `buildInputs` and removing these seems to work well enough under Miriway. Can you confirm this under whatever setup you're using?
