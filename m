From: "KSJ2000" <KSJ2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qbittorrent: 5.0.1 -> 5.0.2; move to by-name; modernize derivation
Date: Fri, 22 Nov 2024 13:49:09 +0000
Message-ID: <358115.rc1853945500@nixpkgs.nixlore.dev>
In-Reply-To: <358115.rc1853905590@nixpkgs.nixlore.dev>
References: <358115@nixpkgs.nixlore.dev> <358115.rc1853905590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358115#discussion_r1853945500
X-GitHub-Login: KSJ2000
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

My assumption was something from the sdk was still needed because of:
https://github.com/NixOS/nixpkgs/blob/ad62813bfe59e0cf31b58df0a82201481ee371e2/pkgs/applications/networking/p2p/qbittorrent/default.nix#L54-L55
Am I wrong? If the default from stdenv is enough, why was Cocoa added?
