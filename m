From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] video-downloader: init at 0.12.20
Date: Sun, 15 Dec 2024 14:38:20 +0000
Message-ID: <264447.rc1885725948@nixpkgs.nixlore.dev>
In-Reply-To: <264447.patch.b42224fbbf42@nixpkgs.nixlore.dev>
References: <264447@nixpkgs.nixlore.dev> <264447.patch.b42224fbbf42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264447#discussion_r1885725948
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/video-downloader/package.nix b/pkgs/by-name/vi/video-downloader/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  # would require network connectivity
> +  doCheck = false;
> +
> +  dontWrapGApps = true;
> +
> +  preFixup = ''
> +    makeWrapperArgs+=(
> +      "''${gappsWrapperArgs[@]}"

```suggestion
      "''${gappsWrapperArgs[@]}"
      --prefix PATH : ${lib.makeBinPath [ ffmpeg ]}
```
