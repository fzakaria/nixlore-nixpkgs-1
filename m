From: "Elec3137" <Elec3137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpv: cannot take screenshots in AVIF, JXL or WebP
Date: Wed, 07 Jan 2026 19:40:16 +0000
Message-ID: <330125.c3720466911@nixpkgs.nixlore.dev>
In-Reply-To: <330125@nixpkgs.nixlore.dev>
References: <330125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330125#issuecomment-3720466911
X-GitHub-Login: Elec3137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if you want jxl you'll probably need to override mpv to use ffmpeg-full

Mostly for posterity, here's an example to do this in nixos:
```nix
environment.systemPackages = [
  (mpv.override { mpv-unwrapped = pkgs.mpv-unwrapped.override { ffmpeg = pkgs.ffmpeg-full; }; })
];
```

I have confirmed this works in 26.05 (unstable)
