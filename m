From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdenlive: Unsupported video codec: libaom-av1
Date: Sun, 28 Apr 2024 22:37:58 +0000
Message-ID: <272526.c2081682982@nixpkgs.nixlore.dev>
In-Reply-To: <272526@nixpkgs.nixlore.dev>
References: <272526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272526#issuecomment-2081682982
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't easily bisect the kdenlive derivation itself as it fails to load pipewire shared libraries probably due to skew between my base system and the built kdenlive.

However I ran a bisection on `mlt` with the `ffmpeg-full` override and found e92546a987a7667ff12aa138f673f495ec3fb8a6 to be the culprit. At first glance this seems like it should be unrelated.

bisect script
```zsh
#!/usr/bin/env zsh

set -ux

nix-build -E '
	let
		inherit (import ./. {}) pkgs;
	in
		pkgs.mlt.override { ffmpeg = pkgs.ffmpeg-full; }
' || exit 125
codecs=$(result/bin/melt -query video_codecs)
[[ $? = 0 ]] || exit 125

grep -wF libaom-av1 <<<$codecs
```
