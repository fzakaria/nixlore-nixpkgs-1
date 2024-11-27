From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qbittorrent: 5.0.1 -> 5.0.2; move to by-name; modernize derivation
Date: Wed, 27 Nov 2024 08:59:24 +0000
Message-ID: <358115.rc1860247665@nixpkgs.nixlore.dev>
In-Reply-To: <358115.patch.d2d419c37fd1@nixpkgs.nixlore.dev>
References: <358115@nixpkgs.nixlore.dev> <358115.patch.d2d419c37fd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358115#discussion_r1860247665
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qb/qbittorrent/package.nix b/pkgs/by-name/qb/qbittorrent/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +    wrapGAppsHook3
> +    qt6.wrapQtAppsHook
> +  ];
> +
> +  buildInputs =
> +    [
> +      boost
> +      hicolor-icon-theme

```suggestion
```

I don't think `hicolor-icon-theme` is needed, neither [upstream][1] nor [Debian][2] include it.

[1]: https://github.com/qbittorrent/qBittorrent/blob/master/INSTALL
[2]: https://packages.debian.org/source/sid/qbittorrent

The `openssl` and `zlib` buildInputs addition should be fine, although they're already propagate by qtbase.
