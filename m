From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud31Packages.apps.memories: package by hand to remove pre-compiled binaries; nextcloud31Packages.apps.recognize: more cleanup
Date: Tue, 11 Mar 2025 18:08:25 +0000
Message-ID: <388067.rc1989874822@nixpkgs.nixlore.dev>
In-Reply-To: <388067.patch.2bd9e401fd39@nixpkgs.nixlore.dev>
References: <388067@nixpkgs.nixlore.dev> <388067.patch.2bd9e401fd39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388067#discussion_r1989874822
X-GitHub-Login: Ma27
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

Does memories assume that one of those exists?
If so, I think we'd also have to restrict meta.platforms, right?
