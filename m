From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] niri: refactor & cleanup
Date: Tue, 08 Oct 2024 16:33:41 +0000
Message-ID: <347232.rc1792189807@nixpkgs.nixlore.dev>
In-Reply-To: <347232.rc1792109570@nixpkgs.nixlore.dev>
References: <347232@nixpkgs.nixlore.dev> <347232.rc1792109570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347232#discussion_r1792189807
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/niri/package.nix b/pkgs/by-name/ni/niri/package.nix
> @@ -38,56 +47,76 @@ rustPlatform.buildRustPackage rec {
> [...]
> +  postInstall =
> +    ''
> +      install -Dm0644 resources/niri.desktop -t $out/share/wayland-sessions
> +    ''
> +    + lib.optionalString withSystemd ''
> +      install -Dm0755 resources/niri-session -t $out/bin
> +      install -Dm0644 resources/niri{-shutdown.target,.service} -t $out/share/systemd/user
> +      install -Dm0644 resources/niri-portals.conf -t $out/share/xdg-desktop-portal

> Is xdg-desktop-portal inherently tied to systemd?

There is a close tie, but AFAIK it *might* be able to run with just dbus -- so it'd probably be better gated by `withDbus`
