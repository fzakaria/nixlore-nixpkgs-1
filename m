From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-screenrec: unstable-2023-09-17 -> 0.1.3
Date: Mon, 04 Mar 2024 07:20:44 +0000
Message-ID: <273965.r1913523707@nixpkgs.nixlore.dev>
In-Reply-To: <273965@nixpkgs.nixlore.dev>
References: <273965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273965#pullrequestreview-1913523707
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

@Janik-Haag [The Arch wiki](https://wiki.archlinux.org/title/Hardware_video_acceleration#Configuring_VA-API) has some pointers on this; `LIBVA_DRIVER_NAME` should be set accordingly, along with having the appropriate driver configured.

Also, I couldn't run it directly from a build against the PR branch (due to glibc mismatch), but instead overlaid the new expression into my config. Runs fine :+1: (swayfx 0.3.2, intel dgpu)

```
$ wl-screenrec --version
wl-screenrec 0.1.3

$ wl-screenrec
Using output DP-4
Opening libva device from DRM device /dev/dri/renderD128
7 fps
56 fps
60 fps
59 fps
```

Reviewed-by: eclairevoyant <eclairevoyant@users.noreply.github.com>
