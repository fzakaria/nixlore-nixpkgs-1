From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amnezia-vpn: init at 4.8.2.3; nixos/programs/amnezia-vpn: init
Date: Tue, 31 Dec 2024 19:02:54 +0000
Message-ID: <367972.rc1900237049@nixpkgs.nixlore.dev>
In-Reply-To: <367972.rc1900235886@nixpkgs.nixlore.dev>
References: <367972@nixpkgs.nixlore.dev> <367972.rc1900235886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367972#discussion_r1900237049
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amnezia-vpn/package.nix b/pkgs/by-name/am/amnezia-vpn/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +  postPatch = ''
> +    # fix amneziaWG protocol
> +    substituteInPlace client/platforms/linux/daemon/wireguardutilslinux.cpp \
> +      --replace-fail 'm_tunnel.start(appPath.filePath("../../client/bin/wireguard-go"), wgArgs);' 'm_tunnel.start("${amneziawg-go}/bin/amneziawg-go", wgArgs);'
> +
> +    # fix service dns flush
> +    substituteInPlace service/server/router_linux.cpp \
> +      --replace-fail '|| QFileInfo::exists("/usr/lib/systemd/system/nscd.service"))' '|| QFileInfo::exists("/run/systemd/propagate/nscd.service"))'

Yeap, don't know how to fix this another way
