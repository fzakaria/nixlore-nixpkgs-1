From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: use default configure script on windows
Date: Sat, 04 Jan 2025 03:23:12 +0000
Message-ID: <366922.c2570029320@nixpkgs.nixlore.dev>
In-Reply-To: <366922@nixpkgs.nixlore.dev>
References: <366922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366922#issuecomment-2570029320
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Your changes only affect mingw targets

Functionally yes, but a side effect of the changes here also (un)set specific variables, changing the inputs to the derivation on all platforms. Specifically, this is due to `dontConfigure` being unset (previously it was false on platforms except windows), and `patches` now being set (to either an empty list or a list with the patch for windows)

You can run the following on the branch locally to confirm:

```console
$ nix eval -f . zlib
«derivation /nix/store/hb0n5zklixsmzn25aqwdqwaa21w6n0i2-zlib-1.3.1.drv»

$ git checkout HEAD~1
Previous HEAD position was 9cdecc175cf8 zlib: use default configure script on windows
HEAD is now at 07a7125ced68 libgbm: 24.3.2 -> 24.3.3 (#370701)

$ nix eval -f . zlib
«derivation /nix/store/abf7wzy1ph4a3rhxn9lqq5ib39mb4bip-zlib-1.3.1.drv»
```
