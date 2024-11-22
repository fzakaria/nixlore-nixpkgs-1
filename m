From: "KSJ2000" <KSJ2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qbittorrent: 5.0.1 -> 5.0.2; move to by-name; modernize derivation
Date: Fri, 22 Nov 2024 14:42:05 +0000
Message-ID: <358115.rc1854019828@nixpkgs.nixlore.dev>
In-Reply-To: <358115.rc1853905590@nixpkgs.nixlore.dev>
References: <358115@nixpkgs.nixlore.dev> <358115.rc1853905590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358115#discussion_r1854019828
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

So shouldn't the newer apple-sdk_15 be fine as well? or is it too new for x86_64-darwin?
Let's see if ofborg builds and if not, I'll downgrade to apple-sdk_11 since on aarch64-darwin it built and ran just fine with the newer sdk even if not on macos 15.
