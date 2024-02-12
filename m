From: "athre0z" <athre0z@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recent update causes VLC to segfault
Date: Mon, 12 Feb 2024 21:20:11 +0000
Message-ID: <283083.c1939603641@nixpkgs.nixlore.dev>
In-Reply-To: <283083@nixpkgs.nixlore.dev>
References: <283083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283083#issuecomment-1939603641
X-GitHub-Login: athre0z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I'm interpreting what I've seen during my single-stepping through ffmpeg code correctly, it does not actually seem to be using libva to initialize the Nvidia VDPAU driver. I don't even have `libva-vdpau-driver` installed here. This might be an unrelated issue, or perhaps a similar bug in ffmpeg code?

Either way, I'm happy to report that cherry-picking [this ffmpeg patch](https://github.com/FFmpeg/FFmpeg/commit/e9c93009fc34ca9dfcf0c6f2ed90ef1df298abf7.patch) fixes the crash and revives video playback:
```console
nix build --impure --expr 'with import <nixpkgs> {}; (pkgs.enableDebugging pkgs.vlc).override { ffmpeg = pkgs.enableDebugging (pkgs.ffmpeg.overrideAttrs (self: prev: { patches = prev.patches ++ [ ./e9c93009fc34ca9dfcf0c6f2ed90ef1df298abf7.patch ]; }) ); }'
```
**Edit:** I'll create a PR to get the patch in here.
