From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rubyPackages.prism
Date: Mon, 30 Dec 2024 22:13:34 +0000
Message-ID: <369508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369508
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build `rubyPackages.prism`

## Build log

Build Log
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
buildFlags:
WARNING:  You build with buildroot.
  Build root: /
  Bin dir: /nix/store/dd2ggl07f6pr41z6hsq4v02qa44252fs-ruby3.3-prism-0.24.0/lib/ruby/gems/3.3.0/bin
  Gem home: /nix/store/dd2ggl07f6pr41z6hsq4v02qa44252fs-ruby3.3-prism-0.24.0/lib/ruby/gems/3.3.0
  Plugins dir: /nix/store/dd2ggl07f6pr41z6hsq4v02qa44252fs-ruby3.3-prism-0.24.0/lib/ruby/gems/3.3.0/plugins
Building native extensions. This could take a while...
ERROR:  Error installing /nix/store/pdz3az8x133jr5dbjhpvb4666ap4j0m0-prism-0.24.0.gem:
        ERROR: Failed to build gem native extension.

    current directory: /nix/store/dd2ggl07f6pr41z6hsq4v02qa44252fs-ruby3.3-prism-0.24.0/lib/ruby/gems/3.3.0/gems/prism-0.24.0/ext/prism
/nix/store/68vbbsy3rdnz2yxaczl4rfj24v566z3v-ruby-3.3.6/bin/ruby extconf.rb
checking for prism.h in /nix/store/dd2ggl07f6pr41z6hsq4v02qa44252fs-ruby3.3-prism-0.24.0/lib/ruby/gems/3.3.0/gems/prism-0.24.0/include... yes
checking for prism/extension.h in /nix/store/dd2ggl07f6pr41z6hsq4v02qa44252fs-ruby3.3-prism-0.24.0/lib/ruby/gems/3.3.0/gems/prism-0.24.0/ext... yes
checking for whether -fvisibility=hidden is accepted as CFLAGS... yes
compiling build/static/pack.o
compiling build/static/diagnostic.o
src/diagnostic.c: In function 'pm_diagnostic_list_append':
src/diagnostic.c:328:69: error: 'calloc' sizes specified with 'sizeof' in the earlier argument and not in the later argument [-Werror=calloc-transposed-args]
  328 |     pm_diagnostic_t *diagnostic = (pm_diagnostic_t *) calloc(sizeof(pm_diagnostic_t), 1);
      |                                                                     ^~~~~~~~~~~~~~~
src/diagnostic.c:328:69: note: earlier argument should specify number of elements, later size of each element
src/diagnostic.c: In function 'pm_diagnostic_list_append_format':
src/diagnostic.c:359:69: error: 'calloc' sizes specified with 'sizeof' in the earlier argument and not in the later argument [-Werror=calloc-transposed-args]
  359 |     pm_diagnostic_t *diagnostic = (pm_diagnostic_t *) calloc(sizeof(pm_diagnostic_t), 1);
      |                                                                     ^~~~~~~~~~~~~~~
src/diagnostic.c:359:69: note: earlier argument should specify number of elements, later size of each element
cc1: all warnings being treated as errors
make: *** [Makefile:54: build/static/diagnostic.o] Error 1
*** extconf.rb failed ***
Could not create Makefile due to some reason, probably lack of necessary
libraries and/or headers.  Check the mkmf.log file for more details.  You may
need configuration options.

Provided configuration options:
        --with-opt-dir
        --without-opt-dir
        --with-opt-include=${opt-dir}/include
        --without-opt-include
        --with-opt-lib=${opt-dir}/lib
        --without-opt-lib
        --with-make-prog
        --without-make-prog
        --srcdir=.
        --curdir
        --ruby=/nix/store/68vbbsy3rdnz2yxaczl4rfj24v566z3v-ruby-3.3.6/bin/$(RUBY_BASE_NAME)
        --enable-debug-mode-build
        --disable-debug-mode-build
extconf.rb:41:in `system': Command failed with exit 2: make (RuntimeError)
        from extconf.rb:41:in `block in make'
        from extconf.rb:40:in `chdir'
        from extconf.rb:40:in `make'
        from extconf.rb:92:in `<main>'

To see why this extension failed to compile, please check the mkmf.log which can be found here:

  /nix/store/dd2ggl07f6pr41z6hsq4v02qa44252fs-ruby3.3-prism-0.24.0/lib/ruby/gems/3.3.0/extensions/x86_64-linux/3.3.0/prism-0.24.0/mkmf.log

extconf failed, exit code 1

Gem files will remain installed in /nix/store/dd2ggl07f6pr41z6hsq4v02qa44252fs-ruby3.3-prism-0.24.0/lib/ruby/gems/3.3.0/gems/prism-0.24.0 for inspection.
Results logged to /nix/store/dd2ggl07f6pr41z6hsq4v02qa44252fs-ruby3.3-prism-0.24.0/lib/ruby/gems/3.3.0/extensions/x86_64-linux/3.3.0/prism-0.24.0/gem_make.out
```
## Additional context

## Metadata

## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369508
