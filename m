From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ldc: 1.36.0 -> 1.38.0, clean up
Date: Mon, 13 May 2024 23:11:43 +0000
Message-ID: <293417.c2108960407@nixpkgs.nixlore.dev>
In-Reply-To: <293417@nixpkgs.nixlore.dev>
References: <293417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293417#issuecomment-2108960407
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tilix fails to build because gtkd fails to build, and gtkd fails to build because
of something I'm guessing is in the fixup phase:
```
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/h69b9p2x7kfv6ijc5cxy8kkbifpdcgif-gtkd-3.10.0
checking for references to /tmp/nix-build-gtkd-3.10.0.drv-0/ in /nix/store/h69b9p2x7kfv6ijc5cxy8kkbifpdcgif-gtkd-3.10.0...
patching script interpreter paths in /nix/store/h69b9p2x7kfv6ijc5cxy8kkbifpdcgif-gtkd-3.10.0
stripping (with command strip and flags -S -p) in  /nix/store/h69b9p2x7kfv6ijc5cxy8kkbifpdcgif-gtkd-3.10.0/lib
chmod: changing permissions of '/lib/pkgconfig/atk-bridge-2.0.pc': Operation not permitted
/nix/store/558iw5j1bk7z6wrg8cp96q2rx03jqj1v-stdenv-linux/setup: line 131: pop_var_context: head of shell_variables not a function context
```

Inochi fails because the json library attempts to throw an immutable exception:
```
../.dub/packages/fghj/1.0.2/fghj/source/fghj/fghj.d(244,19): Deprecation: cannot throw object of qualified type `immutable(EmptyFghjException)`
```
[fghj.d(244)](https://github.com/Inochi2D/fghj/blob/main/source/fghj/fghj.d#L244)

I can't find anything in the changelogs for 2.107-2.108 about this either...
