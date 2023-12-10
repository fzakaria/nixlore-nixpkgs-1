From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mpv using nvdec-copy instead of nvdec
Date: Sun, 10 Dec 2023 10:43:48 +0000
Message-ID: <272710.c1848926259@nixpkgs.nixlore.dev>
In-Reply-To: <272710@nixpkgs.nixlore.dev>
References: <272710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272710#issuecomment-1848926259
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mpv is being built with ffmpeg 6, which is [built with](https://github.com/NixOS/nixpkgs/blob/b4372c4924d9182034066c823df76d6eaf1f4ec4/pkgs/development/libraries/ffmpeg/generic.nix#L556) `nv-codec-headers-11`, while mpv is built with `nv-codec-headers`.

Thanks for drawing my attention to that line in the ffmpeg derivation over on discord, @Wlnfr

So I tested if that was the source of the issue, and indeed, this used `nvdec` as desired:
```
pkgs.wrapMpv (pkgs.mpv-unwrapped.override { nv-codec-headers = pkgs.nv-codec-headers-11; }) {}
```
