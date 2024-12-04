From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] jellyfin-ffmpeg: use regular ffmpeg
Date: Wed, 04 Dec 2024 21:53:33 +0000
Message-ID: <354936.rc1870330555@nixpkgs.nixlore.dev>
In-Reply-To: <354936.patch.9759ab342835@nixpkgs.nixlore.dev>
References: <354936@nixpkgs.nixlore.dev> <354936.patch.9759ab342835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354936#discussion_r1870330555
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jellyfin-ffmpeg/package.nix b/pkgs/by-name/je/jellyfin-ffmpeg/package.nix
> @@ -1,43 +1,112 @@
> [...]
> -    description = "${old.meta.description} (Jellyfin fork)";
> -    homepage = "https://github.com/jellyfin/jellyfin-ffmpeg";
> -    maintainers = with lib.maintainers; [ justinas ];
> -    pkgConfigModules = [ "libavutil" ];
> -  };
> -})
> +
> +  ffmpegVariant = "barebones";

Found a (silent) problem with using `barebones` here: Jellyfin uses the `ffprobe` binary to analyze media, which as of this commit is included in `headless`, but not `barebones`.

```
System.ComponentModel.Win32Exception (2): An error occurred trying to start process '/nix/store/0a2kih298ca607i07bd10lcrkfda9qm1-jellyfin-ffmpeg-7.0.2-5-bin/bin/ffprobe' with working directory '/var/lib/jellyfin'. No such file or directory
```

Let's set `buildFfprobe = true;` for `jellyfin-ffmpeg`.
