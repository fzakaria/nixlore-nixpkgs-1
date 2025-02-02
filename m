From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] parabolic: 2024.5.0 -> 2025.1.4
Date: Sun, 02 Feb 2025 07:45:26 +0000
Message-ID: <378350.rc1938425562@nixpkgs.nixlore.dev>
In-Reply-To: <378350.patch.40e2d8c24ed0@nixpkgs.nixlore.dev>
References: <378350@nixpkgs.nixlore.dev> <378350.patch.40e2d8c24ed0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378350#discussion_r1938425562
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/parabolic/package.nix b/pkgs/by-name/pa/parabolic/package.nix
> @@ -1,77 +1,119 @@
> [...]
> +    (if useQtInterface then "qtWrapperArgs" else "gappsWrapperArgs")
> +    + ''+=(--prefix PATH : ${
> +      lib.makeBinPath [
> +        aria2
> +        ffmpeg
> +        yt-dlp
> +      ]
> +    })'';

```suggestion
  preFixup =
    lib.optionalString (uiPlatform == "gnome") "gappsWrapperArgs"
    + lib.optionalString (uiPlatform == "qt") "qtWrapperArgs"
    + "+=(--prefix PATH : ${
      lib.makeBinPath [
        aria2
        ffmpeg
        yt-dlp
      ]
    })";
```
