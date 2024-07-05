From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Refactor texinfo and update 7.0.3 -> 7.1
Date: Fri, 05 Jul 2024 17:27:42 +0000
Message-ID: <289690.c2211190446@nixpkgs.nixlore.dev>
In-Reply-To: <289690@nixpkgs.nixlore.dev>
References: <289690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289690#issuecomment-2211190446
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Bisect says [0626ef8](https://github.com/NixOS/nixpkgs/commit/0626ef812400f2653a56674d293e4749a7dddc8c) `texinfo: refactor` broke `ffmpeg_4` build on `staging` as:
>
> ```
> $ nix build --no-link -f. ffmpeg_4
> ...
> HTML    doc/ffplay.html
> makeinfo: error parsing ./doc/t2h.pm: Undefined subroutine &Texinfo::Config::set_from_init_file called at ./doc/t2h.pm line 24.
> ```
I’m also seeing this error building zsh on staging.
```
make[1]: Entering directory '/private/tmp/nix-build-zsh-5.9.drv-0/zsh-5.9/Doc'
d=`echo 'May 14, 2022'`; \
v="<font size=\"-1\">Zsh version 5.9, released on $d.</font>"; \
case 'texi2any -c TEXI2HTML=1' in \
  *texi2any*) echo "set_from_init_file('PRE_BODY_CLOSE','$v');" ;; \
  *) echo "\$PRE_BODY_CLOSE = '$v';" ;; \
esac > texi2html.conf
texi2any -c TEXI2HTML=1 --output . --ifinfo --split=chapter --node-files \
             --init-file texi2html.conf ./zsh.texi
texi2any: error parsing ./texi2html.conf: Undefined subroutine &Texinfo::Config::set_from_init_file called at ./texi2html.conf line 1.
make[1]: *** [Makefile:320: zsh_toc.html] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-zsh-5.9.drv-0/zsh-5.9/Doc'
```
