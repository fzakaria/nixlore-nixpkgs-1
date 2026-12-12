From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: albert
Date: Sat, 12 Dec 2026 11:23:19 +0000
Message-ID: <601191.c7650678310@nixpkgs.nixlore.dev>
In-Reply-To: <601191@nixpkgs.nixlore.dev>
References: <601191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/601191#issuecomment-7650678310
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212112319.Mt3tMvrMgyxbTUBeVIn6tDhXyApPBX3rvQ4zSCeuMy0@z>

> Hydra doesn’t try to build the package.

Hydra [doesn't build unfree software](https://github.com/NixOS/nixpkgs/blob/136cdd50224e5d0b1ee939034a369ac37546396a/ci/eval/outpaths.nix#L69), which [includes `albert`](https://github.com/NixOS/nixpkgs/blob/11b55e4cd0254555ff8a218eafca65210432d8ad/pkgs/by-name/al/albert/package.nix#L82).

This said, I can indeed reproduce an error on `nixos-26.11` and I'll hopefully address it in the coming days:

```shellSession
$ NIXPKGS_ALLOW_UNFREE=1 nix build --impure github:nixos/nixpkgs/550d9db0aa2041ea06ccae392bb5f3f7c0dd584a#albert -L
# ...
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/0r3fnad259z42cy4w9w7hxjdzkk93a9v-albert-35.2.0
       Last 25 log lines:
       >       |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       >    40 |         {{
       >       |         ~~
       >    41 |             "set",
       >       |             ~~~~~~
       >    42 |             tr("Set input text"),
       >       |             ~~~~~~~~~~~~~~~~~~~~~
       >    43 |             [&]{ app().show(h.trigger); },
       >       |             ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       >    44 |             false
       >       |             ~~~~~
       >    45 |         }},
       >       |         ~~~
       >    46 |         h.trigger
       >       |         ~~~~~~~~~
       >    47 |         );
       >       |         ~
       > /build/source/include/albert/item.h:19:21: warning: inlining failed in call to 'albert::Action::~Action() noexcept': call is unlikely and code size would grow [-Winline]
       >    19 | class ALBERT_EXPORT Action final
       >       |                     ^~~~~~
       > /build/source/src/app/triggersqueryhandler.cpp:48:1: note: called from here
       >    48 | }
       >       | ^
       > make[1]: *** [CMakeFiles/Makefile2:1075: CMakeFiles/libalbert.dir/all] Error 2
       > make: *** [Makefile:159: all] Error 2
       For full logs, run:
         nix log /nix/store/jznpxfzb019124irkpf0ifjl7hd27jhy-albert-35.2.0.drv
```
