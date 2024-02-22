From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] niri: 0.1.1 -> 0.1.2
Date: Thu, 22 Feb 2024 20:40:33 +0000
Message-ID: <289578.rc1499909682@nixpkgs.nixlore.dev>
In-Reply-To: <289578.patch.d2c4fa1bd52d@nixpkgs.nixlore.dev>
References: <289578@nixpkgs.nixlore.dev> <289578.patch.d2c4fa1bd52d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289578#discussion_r1499909682
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/niri/package.nix b/pkgs/by-name/ni/niri/package.nix
> @@ -64,6 +64,22 @@ rustPlatform.buildRustPackage rec {
> [...]
> +    cp ${src}/resources/niri-session $out/bin/niri-session
> +    cp ${src}/resources/niri.service $out/share/systemd/user/niri.service
> +    cp ${src}/resources/niri-shutdown.target $out/share/systemd/user/niri-shutdown.target
> +    cp ${src}/resources/niri.desktop $out/share/wayland-sessions/niri.desktop
> +    cp ${src}/resources/niri-portals.conf $out/share/xdg-desktop-portal/niri-portals.conf
> +  '';
> +
> +  postFixup = ''sed -i "s#/usr#$out#" $out/share/systemd/user/niri.service'';

```suggestion
  postFixup = ''
    sed -i "s#/usr#$out#" $out/share/systemd/user/niri.service
  '';
```

also please use substituteInPlace with --replace-fail, so that we notice when this fails in a future update
