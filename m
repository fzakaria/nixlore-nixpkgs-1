From: "beardhatcode" <beardhatcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud31Packages.apps.memories: package by hand to remove pre-compiled binaries; nextcloud31Packages.apps.recognize: more cleanup
Date: Tue, 11 Mar 2025 19:44:52 +0000
Message-ID: <388067.rc1990018189@nixpkgs.nixlore.dev>
In-Reply-To: <388067.rc1989876790@nixpkgs.nixlore.dev>
References: <388067@nixpkgs.nixlore.dev> <388067.rc1989876790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388067#discussion_r1990018189
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/apps/memories.nix b/pkgs/servers/nextcloud/packages/apps/memories.nix
> @@ -0,0 +1,89 @@
> [...]
> +
> +  postPatch = ''
> +    ln -s ${lib.getExe go-vod} bin-ext/go-vod
> +    for bin in bin-ext/{go-vod-aarch64,go-vod-amd64}; do
> +      ln -sf go-vod $bin
> +    done
> +
> +    for bin in bin-ext/{exiftool-aarch64-glibc,exiftool-aarch64-musl,exiftool-amd64-glibc,exiftool-amd64-musl}; do

I think that might be a good idea. 

The files below are good targets I think:

https://github.com/pulsejet/memories/blob/master/lib/Settings/SystemConfig.php
https://github.com/pulsejet/memories/blob/master/lib/Service/BinExt.php
