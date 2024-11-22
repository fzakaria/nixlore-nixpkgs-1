From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qbittorrent: 5.0.1 -> 5.0.2; move to by-name; modernize derivation
Date: Fri, 22 Nov 2024 14:08:53 +0000
Message-ID: <358115.rc1853971906@nixpkgs.nixlore.dev>
In-Reply-To: <358115.rc1853905590@nixpkgs.nixlore.dev>
References: <358115@nixpkgs.nixlore.dev> <358115.rc1853905590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358115#discussion_r1853971906
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qb/qbittorrent/package.nix b/pkgs/by-name/qb/qbittorrent/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +      qt6.qtsvg
> +      qt6.qttools
> +      zlib
> +    ]
> +    ++ lib.optionals guiSupport [ dbus ]
> +    ++ lib.optionals (guiSupport && stdenv.hostPlatform.isLinux) [ qt6.qtwayland ]
> +    ++ lib.optionals trackerSearch [ python3 ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_15 ];

Since https://github.com/NixOS/nixpkgs/pull/353256 was merged, for QT6 to work, `apple-sdk_11` is needed for x86_64-darwin.
