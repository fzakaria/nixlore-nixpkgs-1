From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] WIP: archivebox: 0.7.2 -> 0.8.6rc3; nixos/archivebox: init
Date: Sat, 09 Nov 2024 20:56:13 +0000
Message-ID: <354836.rc1835523217@nixpkgs.nixlore.dev>
In-Reply-To: <354836.patch.7fb073b9021a@nixpkgs.nixlore.dev>
References: <354836@nixpkgs.nixlore.dev> <354836.patch.7fb073b9021a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354836#discussion_r1835523217
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/archivebox/package.nix b/pkgs/by-name/ar/archivebox/package.nix
> @@ -1,104 +1,185 @@
> [...]
> +        [
> +          "--set CHROME_BINARY ${chromium}/bin/chromium-browser"
> +        ]
> +      else
> +        [
> +          "--set-default USE_CHROME False"
> +        ]
> +    );

```suggestion
      "--set YOUTUBEDL_BINARY ${lib.meta.getExe yt-dlp}"
      (
        if (lib.meta.availableOn stdenv.hostPlatform chromium)
        then "--set CHROME_BINARY ${lib.getExe' chromium "chromium-browser"}"
        else "--set-default USE_CHROME False"
      )
    ];
```
