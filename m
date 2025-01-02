From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amnezia-vpn: init at 4.8.2.3; nixos/programs/amnezia-vpn: init
Date: Thu, 02 Jan 2025 22:33:04 +0000
Message-ID: <367972.rc1901318850@nixpkgs.nixlore.dev>
In-Reply-To: <367972.patch.28d233678536@nixpkgs.nixlore.dev>
References: <367972@nixpkgs.nixlore.dev> <367972.patch.28d233678536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367972#discussion_r1901318850
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amnezia-vpn/package.nix b/pkgs/by-name/am/amnezia-vpn/package.nix
> @@ -0,0 +1,173 @@
> [...]
> +    mkdir -p $out/local/bin
> +    cp ../deploy/data/linux/client/bin/update-resolv-conf.sh $out/local/bin/
> +    # install .desktop item
> +    mkdir -p $out/share/applications
> +    cp ../AppDir/AmneziaVPN.desktop $out/share/applications/
> +    # install icon
> +    mkdir -p $out/share/pixmaps/
> +    cp ../deploy/data/linux/AmneziaVPN.png $out/share/pixmaps/

```suggestion
    mkdir -p $out/bin $out/local/bin $out/share/applications $out/share/pixmaps/
    cp client/AmneziaVPN service/server/AmneziaVPN-service $out/bin/
    cp ../deploy/data/linux/client/bin/update-resolv-conf.sh $out/local/bin/
    cp ../AppDir/AmneziaVPN.desktop $out/share/applications/
    cp ../deploy/data/linux/AmneziaVPN.png $out/share/pixmaps/
```
$out/locan is a pretty none standard location for us
