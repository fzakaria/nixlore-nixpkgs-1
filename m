From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal-cosmic: init at unstable-2023-12-07
Date: Thu, 07 Dec 2023 23:38:57 +0000
Message-ID: <266697.rc1419770011@nixpkgs.nixlore.dev>
In-Reply-To: <266697.patch.f6b3cb4a2660@nixpkgs.nixlore.dev>
References: <266697@nixpkgs.nixlore.dev> <266697.patch.f6b3cb4a2660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266697#discussion_r1419770011
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  # obscure winit backend.
> +  RUSTFLAGS = map (a: "-C link-arg=${a}") [
> +    "-Wl,--push-state,--no-as-needed"
> +    "-lEGL"
> +    "-lwayland-client"
> +    "-Wl,--pop-state"
> +  ];
> +

```suggestion

  postInstall = ''
    mkdir -p $out/share/{dbus-1/services,xdg-desktop-portal/portals}
    cp data/*.service $out/share/dbus-1/services/
    cp data/cosmic.portal $out/share/xdg-desktop-portal/portals/
  '';

```

You need to copy portal data files in as well for it to properly function. But otherwise it seems to work with cosmic-comp in my testing
