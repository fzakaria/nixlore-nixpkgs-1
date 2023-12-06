From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groff: Update site.tmac to fix glyph usage errors in man pages
Date: Wed, 06 Dec 2023 02:28:53 +0000
Message-ID: <272363.c1841984597@nixpkgs.nixlore.dev>
In-Reply-To: <272363@nixpkgs.nixlore.dev>
References: <272363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272363#issuecomment-1841984597
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tested the build of `man-db` on `x86_64-linux` and things look great! The output issue is gone!
```
$ nix build github:afh/nixpkgs/groff-man-compat#man --print-out-paths 
/nix/store/dj0k08m051b3zn4sgyrvl3q7zpr2561s-man-db-2.11.2

$ nix-shell -p nix-info --run "nix-info -m" | sed -E "s|$HOME|\$HOME|g"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.3-1-MANJARO, Manjaro Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `$HOME/.nix-defexpr/channels/nixpkgs`
```
Thank you very much! Also, ofborg is still eval-ing but I suspect this would lead to a mass rebuild... Maybe it should be targeted at `staging{,-next}`? Thanks!

_Update:_ well, ofborg has spoken, definitely massive! `nixpkgs-review` shows that:
```console
these 48524 derivations will be built:
  /nix/store/m9v8ry9s5yqfbg5lb6shmxp7hagkqvc6-groff-1.23.0.drv
  ...
```
Is that the whole of nixpkgs? I cannot do `nixpkgs-review` on my puny laptop now, sorry...
