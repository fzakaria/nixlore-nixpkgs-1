From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Update mblock-mlink sha256 hash
Date: Mon, 16 Sep 2024 20:21:39 +0000
Message-ID: <339131.c2353893748@nixpkgs.nixlore.dev>
In-Reply-To: <339131@nixpkgs.nixlore.dev>
References: <339131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339131#issuecomment-2353893748
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is bizarre... they've changed the file? Also for some reason it's not getting recognised as a Debian package :confused: 

```
$ NIXPKGS_ALLOW_UNFREE=1 nix run -L --impure github:nixos/nixpkgs/70c93acc04ca47e42d06bdff914261b8bcabc951#mblock-mlink
mblock-mlink> Running phase: unpackPhase
mblock-mlink> dpkg-deb: error: '/nix/store/s5ywm3q4s989mvzy6vpm6faks4jd466w-mLink-1.2.0-amd64.deb' is not a Debian format archive
error: builder for '/nix/store/n6an99rrqgdnzz80gqhalkvyl46z4svg-mblock-mlink-1.2.0.drv' failed with exit code 2;
       last 2 log lines:
       > Running phase: unpackPhase
       > dpkg-deb: error: '/nix/store/s5ywm3q4s989mvzy6vpm6faks4jd466w-mLink-1.2.0-amd64.deb' is not a Debian format archive
       For full logs, run 'nix log /nix/store/n6an99rrqgdnzz80gqhalkvyl46z4svg-mblock-mlink-1.2.0.drv'.
```

EDIT ah I see it's actually downloading a HTML file and not the package.

EDIT2: yeah they've put the file behind a captcha on cloudflare. We could work around it by uploading the binary to archive.org?
