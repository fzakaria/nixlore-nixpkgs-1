From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] niri: refactor & cleanup
Date: Thu, 10 Oct 2024 20:05:04 +0000
Message-ID: <347232.rc1796032530@nixpkgs.nixlore.dev>
In-Reply-To: <347232.rc1792119142@nixpkgs.nixlore.dev>
References: <347232@nixpkgs.nixlore.dev> <347232.rc1792119142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347232#discussion_r1796032530
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/niri/package.nix b/pkgs/by-name/ni/niri/package.nix
> @@ -38,56 +47,76 @@ rustPlatform.buildRustPackage rec {
> [...]
> -    install -Dm0644 resources/niri.desktop -t $out/share/wayland-sessions
> -    install -Dm0644 resources/niri-portals.conf -t $out/share/xdg-desktop-portal
> -    install -Dm0644 resources/niri{-shutdown.target,.service} -t $out/share/systemd/user
> -  '';
> +  env = {
> +    # Force linking with libEGL and libwayland-client
> +    # so they can be discovered by `dlopen()`
> +    RUSTFLAGS = toString (

I guess the real question probably is, whether we really want to go into this discussion, or whether we can just add the more explicit `concatStringsSep` and get this PR merged.
