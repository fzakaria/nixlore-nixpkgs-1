From: "savolla" <savolla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pinokio can not install dependencies unless conda is installed separately
Date: Tue, 08 Apr 2025 19:37:52 +0000
Message-ID: <336095.c2787483877@nixpkgs.nixlore.dev>
In-Reply-To: <336095@nixpkgs.nixlore.dev>
References: <336095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336095#issuecomment-2787483877
X-GitHub-Login: savolla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm facing the exact issue in 2025.. But I found a workaround:
```bash
distrobox create \
    --name pinokio \
    --init \
    --additional-flags "--gpus all --device=nvidia.com/gpu=all" \
    --image archlinux:latest
distrobox enter pinokio
```

install packages into the container

```bash
sudo pacman -S pipewire-pulse nss alsa-lib gtk3
```

run appimage as root

```bash
sudo /path/to/Pinokio.appimage --no-sandbox
```
