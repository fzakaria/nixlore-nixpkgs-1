From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud31Packages.apps.memories: package by hand to remove pre-compiled binaries; nextcloud31Packages.apps.recognize: more cleanup
Date: Fri, 14 Mar 2025 15:18:04 +0000
Message-ID: <388067.rc1995766370@nixpkgs.nixlore.dev>
In-Reply-To: <388067.rc1989874822@nixpkgs.nixlore.dev>
References: <388067@nixpkgs.nixlore.dev> <388067.rc1989874822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388067#discussion_r1995766370
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/apps/memories.nix b/pkgs/servers/nextcloud/packages/apps/memories.nix
> @@ -0,0 +1,89 @@
> [...]
> +  src = fetchurl {
> +    url = "https://github.com/pulsejet/memories/releases/download/v${version}/memories.tar.gz";
> +    hash = currentVersionInfo.appHash;
> +  };
> +
> +  postPatch = ''
> +    ln -s ${lib.getExe go-vod} bin-ext/go-vod
> +    for bin in bin-ext/{go-vod-aarch64,go-vod-amd64}; do

That file often changes and I don't really want to maintain patches. The main goal was to remove the vendored binaries here and replace them with symlinks to our system binaries.
