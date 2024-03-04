From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaynotificationcenter: fix default configuration file paths
Date: Mon, 04 Mar 2024 04:26:05 +0000
Message-ID: <292992.rc1510573964@nixpkgs.nixlore.dev>
In-Reply-To: <292992.patch.4c7b6edfdfcf@nixpkgs.nixlore.dev>
References: <292992@nixpkgs.nixlore.dev> <292992.patch.4c7b6edfdfcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292992#discussion_r1510573964
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/swaynotificationcenter/default.nix b/pkgs/applications/misc/swaynotificationcenter/default.nix
> @@ -77,6 +77,7 @@ stdenv.mkDerivation (finalAttrs: rec {
>    postPatch = ''
>      chmod +x build-aux/meson/postinstall.py
>      patchShebangs build-aux/meson/postinstall.py
> +    substituteInPlace src/functions.vala --replace "/usr/local/etc/xdg/swaync" "$out/etc/xdg/swaync"

```suggestion
    substituteInPlace src/functions.vala \
      --replace-fail "/usr/local/etc/xdg/swaync" "$out/etc/xdg/swaync"
```

`--replace` is deprecated
