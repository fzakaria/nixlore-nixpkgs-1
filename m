From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] WIP: archivebox: 0.7.2 -> 0.8.6rc3; nixos/archivebox: init
Date: Sat, 09 Nov 2024 21:14:45 +0000
Message-ID: <354836.rc1835528310@nixpkgs.nixlore.dev>
In-Reply-To: <354836.rc1835523217@nixpkgs.nixlore.dev>
References: <354836@nixpkgs.nixlore.dev> <354836.rc1835523217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354836#discussion_r1835528310
X-GitHub-Login: networkException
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

There's no need to use `chromium-browser` here, btw. Its just a symlink to the normal `chromium` binary which is also set as the mainProgram.

```diff
- then "--set CHROME_BINARY ${lib.getExe' chromium "chromium-browser"}"
+ then "--set CHROME_BINARY ${lib.getExe chromium}"
```
