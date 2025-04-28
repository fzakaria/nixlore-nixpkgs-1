From: "elfenermarcell" <elfenermarcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: noto-fonts-color-emoji: TTF file is broken / incompatible with some apps
Date: Mon, 28 Apr 2025 16:20:24 +0000
Message-ID: <396793.c2835800088@nixpkgs.nixlore.dev>
In-Reply-To: <396793@nixpkgs.nixlore.dev>
References: <396793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396793#issuecomment-2835800088
X-GitHub-Login: elfenermarcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building on `master`, I can't reproduce the issue in firefox, but I can with imagemagick:
```
$ nix-build -A noto-fonts-color-emoji -A unifont
/nix/store/d3x50dmi7bmhqva14yz55sgwfc3pjv0z-noto-fonts-color-emoji-2.047
/nix/store/kx7lv60lh8f866v2a52indmka5ahfsqz-unifont-16.0.03

$ display result/share/fonts/noto/NotoColorEmoji.ttf
display: unable to read font `/tmp/magick-sMjiWPpodTxhb53p9A-eeTuPIggCjK3x' @ error/annotate.c/RenderFreetype/1745.

$ display result-2/share/fonts/unifont.otb
display: unable to read font `/tmp/magick-1oAeg2uOtp4upy7cZFeHUvyYmbrl6UKc' @ error/annotate.c/RenderFreetype/1745.
```
but this works:
```
$ display result-2/share/fonts/opentype/unifont.otf
```
as does for example the regular `noto-fonts`:
```
$ nix-build -A noto-fonts
/nix/store/wsqrlgp7bf10j36z2hb2k23cvvbbap4n-noto-fonts-2025.04.01

$ display result/share/fonts/noto/NotoSans\[wdth\,wght\].ttf
```
I couldn't figure out in what program/font the problem actually is.
