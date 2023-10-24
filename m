From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qbittorrent: 4.5.5 -> 4.6.0 + other changes
Date: Tue, 24 Oct 2023 21:07:38 +0000
Message-ID: <263111.rc1370813695@nixpkgs.nixlore.dev>
In-Reply-To: <263111.patch.42132a930e30@nixpkgs.nixlore.dev>
References: <263111@nixpkgs.nixlore.dev> <263111.patch.42132a930e30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263111#discussion_r1370813695
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/qbittorrent/default.nix b/pkgs/applications/networking/p2p/qbittorrent/default.nix
> @@ -1,43 +1,64 @@
> [...]
> +  buildInputs = [
> +    boost
> +    libtorrent-rasterbar
> +    qtbase
> +    qtsvg
> +    qttools
> +  ]
> +  ++ lib.optional guiSupport dbus

```suggestion
  ++ lib.optional guiSupport dbus
  ++ lib.optionals (guiSupport && stdenv.isLinux) [ qtwayland ];
```
