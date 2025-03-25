From: "beardhatcode" <beardhatcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud31Packages.apps.memories: package by hand to remove pre-compiled binaries; nextcloud31Packages.apps.recognize: more cleanup
Date: Tue, 25 Mar 2025 21:38:25 +0000
Message-ID: <388067.rc2012977335@nixpkgs.nixlore.dev>
In-Reply-To: <388067.patch.2bd9e401fd39@nixpkgs.nixlore.dev>
References: <388067@nixpkgs.nixlore.dev> <388067.patch.2bd9e401fd39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388067#discussion_r2012977335
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/apps/memories.nix b/pkgs/servers/nextcloud/packages/apps/memories.nix
> @@ -0,0 +1,88 @@
> [...]
> +      ffprobe = lib.getExe' ffmpeg-headless "ffprobe";
> +      go-vod = lib.getExe go-vod;
> +    })
> +  ];
> +
> +  postPatch = ''
> +    rm -rf bin-ext/
> +

Remove the signature json such that the admin console does not complain about the missing bin-ext dir and the patched files

> Some files have not passed the integrity check. List of invalid files… Rescan… For more details see the [documentation ↗](https://docs.nextcloud.com/server/30/go.php?to=admin-code-integrity).


```suggestion
    rm appinfo/signature.json

```
