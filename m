From: "nipsy" <nipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: xpilot-ng
Date: Sun, 29 Dec 2024 21:39:24 +0000
Message-ID: <369240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369240
X-GitHub-Login: nipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

1. Install xpilot-ng via whichever mechanism.

## Build log

```
error: builder for '/nix/store/1j63l9js9080vqj3f7p5048c5mxx7k00-xpilot-ng-4.7.3.drv' failed with exit code 2;
       last 25 log lines:
       > suibotdef.c:360:5: error: implicit declaration of function 'Move_point'; did you mean 'Move_init'? [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
       >   360 |     Move_point(&mv, &answer);
       >       |     ^~~~~~~~~~
       >       |     Move_init
       > suibotdef.c: In function 'Get_object_proximity':
       > suibotdef.c:408:5: error: 'return' with no value, in function returning non-void [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-return-mismatch-Wreturn-mismatch8;;]
       >   408 |     return;
       >       |     ^~~~~~
       > suibotdef.c:382:13: note: declared here
       >   382 | static bool Get_object_proximity(player_t *pl, object_t *shot, double sqmaxdist,int maxtime, object_proximity_t *object_proximity){
       >       |             ^~~~~~~~~~~~~~~~~~~~
       > suibotdef.c: In function 'Robot_attack_player':
       > suibotdef.c:875:25: warning: format '%i' expects argument of type 'int', but argument 2 has type 'double' [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wformat-Wformat=8;;]
       >   875 |       printf("no: dir= %i\n",direction);
       >       |                        ~^    ~~~~~~~~~
       >       |                         |    |
       >       |                         int  double
       >       |                        %f
       > make[3]: *** [Makefile:345: suibotdef.o] Error 1
       > make[3]: Leaving directory '/build/xpilot-ng-4.7.3/src/server'
       > make[2]: *** [Makefile:223: all-recursive] Error 1
       > make[2]: Leaving directory '/build/xpilot-ng-4.7.3/src'
       > make[1]: *** [Makefile:287: all-recursive] Error 1
       > make[1]: Leaving directory '/build/xpilot-ng-4.7.3'
       > make: *** [Makefile:207: all] Error 2
       For full logs, run 'nix log /nix/store/1j63l9js9080vqj3f7p5048c5mxx7k00-xpilot-ng-4.7.3.drv'.
```

Full build failure log at https://gist.github.com/nipsy/53da223192a3c1e258ddd5d6f480d531.

## Metadata

```
# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.6, NixOS, 25.05 (Warbler), 25.05.20241219.d70bd19`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/8fwsiv0hd7nw1brkvka0jf1frk3m7qkr-source`
```

## Notify maintainers

@7c6f434c 

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369240
