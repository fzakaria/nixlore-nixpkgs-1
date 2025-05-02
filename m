From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xwax: fix the build (missing alsa-lib input)
Date: Fri, 02 May 2025 21:54:52 +0000
Message-ID: <402378.c2848182471@nixpkgs.nixlore.dev>
In-Reply-To: <402378@nixpkgs.nixlore.dev>
References: <402378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402378#issuecomment-2848182471
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not familiar with the program. But I think the trick is to make the scanner and importers to work:

> /homeless-shelter/libexec/xwax-scan: No such file or directory

If I use `xwax`'s own `./scan` and `./import` with slightly amended shebangs (and `ffmpeg` in the path) I am able to import ogg sample:

```
$ ./xwax -s ./scan -i ./import -l ~/tmdc/ --dummy
# Press `F1` after navigating to the track:
Importing '/home/slyfox/tmdc/tmdc8inv.ogg'...
Track import completed
```
