From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-utils: unstable-2022-11-06 -> 1.2.0, resholve
Date: Tue, 13 Feb 2024 09:04:41 +0000
Message-ID: <285233.c1940828629@nixpkgs.nixlore.dev>
In-Reply-To: <285233@nixpkgs.nixlore.dev>
References: <285233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285233#issuecomment-1940828629
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the removal of `mimetype` seems to degrade some mime associations. i notice this with one of my PDFs:
```sh
$ xdg-mime query filetype ./my.pdf
application/octet-stream
$ PATH=$PATH:/nix/store/r1p31hqim9yx1iw916cp5hzc395k3za9-perl5.38.2-File-MimeInfo-0.33/bin xdg-mime query filetype ./my.pdf
application/pdf
```
the mime definition for pdf is on my system, at /run/current-system/sw/share/mime/application/pdf.xml. i guess `file --mime-type` maybe doesn't read those.

anyway, watch out for this. this affects `xdg-open` as well, naturally. if it's replicable, might be worth bringing back `mimetype`.
