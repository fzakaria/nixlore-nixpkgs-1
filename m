From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sigal: 2.3 -> 2.4
Date: Sun, 24 Dec 2023 06:02:50 +0000
Message-ID: <274590.c1868440489@nixpkgs.nixlore.dev>
In-Reply-To: <274590@nixpkgs.nixlore.dev>
References: <274590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274590#issuecomment-1868440489
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@reckenrode ffmpeg has a build failure on staging-next:

```console
$ nix build github:nixos/nixpkgs/staging-next#ffmpeg
error: builder for '/nix/store/jcqas40djh7da6y9xrvwcn8ww3jndaf6-python3.11-lxml-4.9.3-3.drv' failed with exit code 1;
       last 10 log lines:
       > /nix/store/vpvhjfv5090jwdbzddw4p05i9p2j7ys2-libxml2-2.12.3-dev/include/libxml2/libxml/xpath.h:562:1: note: 'xmlXPathInit' has been explicitly marked deprecated here
       > XML_DEPRECATED
       > ^
       > /nix/store/vpvhjfv5090jwdbzddw4p05i9p2j7ys2-libxml2-2.12.3-dev/include/libxml2/libxml/xmlversion.h:447:43: note: expanded from macro 'XML_DEPRECATED'
       > #    define XML_DEPRECATED __attribute__((deprecated))
       >                                           ^
       > 1 warning generated.
       > cc private/tmp/nix-build-python3.11-lxml-4.9.3-3.drv-0/xmlXPathInitpqduk5bi.o -L/nix/store/a0sdv3sgr8pkcnlrsxcr2iz2hh50zg6r-libxml2-2.12.3/lib -L/nix/store/f1az15zczk8cy556gngdgsyigdx591c6-zlib-1.3/lib -L/nix/store/pmyzvssjl6fw5b7lkdvkhfp1q18jjn10-libxslt-1.1.39/lib -lxml2 -o a.out
       > error: command '/nix/store/z4838r114yg3krnvk2jkg88yn4djp9s7-Toolchains/XcodeDefault.xctoolchain/bin/clang' failed with exit code 1
       > /nix/store/d26cnzf9z308c2myx2kym66cxmiyp9vy-stdenv-darwin/setup: line 1566: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/jcqas40djh7da6y9xrvwcn8ww3jndaf6-python3.11-lxml-4.9.3-3.drv'.
error: 1 dependencies of derivation '/nix/store/afzrm8ilq14r12cfky4cdi1l93wjz6av-gtk-doc-1.33.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dbbg2qfaqaki39zprd7k6f46j6lxgz45-glib-2.78.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/pxrxwfs625qq3dc2izyki3gyircs8dpv-harfbuzz-7.3.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/w6dazj7vif440cyrms1qa5dv9m2kc80s-fontforge-20230101.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hn5251hn9jyp5xbkczbjy9zc9893b6sw-libass-0.17.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lxqjiyacfacqkmxg4nimn9gm4sljh72d-ffmpeg-6.1.drv' failed to build
```
