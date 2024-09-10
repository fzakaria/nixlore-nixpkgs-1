From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: evil-winrm
Date: Tue, 10 Sep 2024 09:51:24 +0000
Message-ID: <340969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340969
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. nix-shell -p evil-winrm

### Build log
```
these 4 derivations will be built:
  /nix/store/pq9zs860rhcb2q8szs28yc25ax1fbf3j-ruby3.3-stringio-0.0.2.drv
  /nix/store/km736v1rskkxni4l2gd6i75ilk7fkjpr-evil-winrm.drv
  /nix/store/szvlma15ivrf06v0q8lrfd2zr9s3rwld-wrapped-ruby-evil-winrm.drv
  /nix/store/lilk686fn8zd5169cyigqsvnjjwzb2q1-evil-winrm-3.5.drv
building '/nix/store/pq9zs860rhcb2q8szs28yc25ax1fbf3j-ruby3.3-stringio-0.0.2.drv'...
Running phase: unpackPhase
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: installPhase
buildFlags: 
WARNING:  You build with buildroot.
  Build root: /
  Bin dir: /nix/store/spv5fw4myvfdsr6bjva1x96j9vj8sy2q-ruby3.3-stringio-0.0.2/lib/ruby/gems/3.3.0/bin
  Gem home: /nix/store/spv5fw4myvfdsr6bjva1x96j9vj8sy2q-ruby3.3-stringio-0.0.2/lib/ruby/gems/3.3.0
  Plugins dir: /nix/store/spv5fw4myvfdsr6bjva1x96j9vj8sy2q-ruby3.3-stringio-0.0.2/lib/ruby/gems/3.3.0/plugins
Building native extensions. This could take a while...
ERROR:  Error installing /nix/store/ws7m9agmpnkwvhvh0gkfsggm6r176a40-stringio-0.0.2.gem:
        ERROR: Failed to build gem native extension.

    current directory: /nix/store/spv5fw4myvfdsr6bjva1x96j9vj8sy2q-ruby3.3-stringio-0.0.2/lib/ruby/gems/3.3.0/gems/stringio-0.0.2/ext/stringio
/nix/store/r0ypxm1x0jf2v1837j7kcz56kjsc7rkp-ruby-3.3.4/bin/ruby extconf.rb
creating Makefile

current directory: /nix/store/spv5fw4myvfdsr6bjva1x96j9vj8sy2q-ruby3.3-stringio-0.0.2/lib/ruby/gems/3.3.0/gems/stringio-0.0.2/ext/stringio
make DESTDIR\= sitearchdir\=./.gem.20240910-31-c38rsc sitelibdir\=./.gem.20240910-31-c38rsc clean

current directory: /nix/store/spv5fw4myvfdsr6bjva1x96j9vj8sy2q-ruby3.3-stringio-0.0.2/lib/ruby/gems/3.3.0/gems/stringio-0.0.2/ext/stringio
make DESTDIR\= sitearchdir\=./.gem.20240910-31-c38rsc sitelibdir\=./.gem.20240910-31-c38rsc
compiling stringio.c
stringio.c: In function 'strio_copy':
stringio.c:483:5: warning: 'RB_OBJ_INFECT' is deprecated: taintedness turned out to be a wrong idea. [-Wdeprecated-declarations]
  483 |     OBJ_INFECT(copy, orig);
      |     ^~~~~~~~~~
In file included from /nix/store/r0ypxm1x0jf2v1837j7kcz56kjsc7rkp-ruby-3.3.4/include/ruby-3.3.0/ruby/internal/core/rstring.h:30,
                 from /nix/store/r0ypxm1x0jf2v1837j7kcz56kjsc7rkp-ruby-3.3.4/include/ruby-3.3.0/ruby/internal/arithmetic/char.h:29,
                 from /nix/store/r0ypxm1x0jf2v1837j7kcz56kjsc7rkp-ruby-3.3.4/include/ruby-3.3.0/ruby/internal/arithmetic.h:24,
                 from /nix/store/r0ypxm1x0jf2v1837j7kcz56kjsc7rkp-ruby-3.3.4/include/ruby-3.3.0/ruby/ruby.h:28,
                 from /nix/store/r0ypxm1x0jf2v1837j7kcz56kjsc7rkp-ruby-3.3.4/include/ruby-3.3.0/ruby.h:38,
                 from stringio.c:14:
/nix/store/r0ypxm1x0jf2v1837j7kcz56kjsc7rkp-ruby-3.3.4/include/ruby-3.3.0/ruby/internal/fl_type.h:859:1: note: declared here
  859 | RB_OBJ_INFECT(VALUE dst, VALUE src)
      | ^~~~~~~~~~~~~
stringio.c: In function 'strio_write':
stringio.c:1295:13: warning: 'RB_OBJ_INFECT' is deprecated: taintedness turned out to be a wrong idea. [-Wdeprecated-declarations]
 1295 |             OBJ_INFECT(ptr->string, str);
      |             ^~~~~~~~~~
/nix/store/r0ypxm1x0jf2v1837j7kcz56kjsc7rkp-ruby-3.3.4/include/ruby-3.3.0/ruby/internal/fl_type.h:859:1: note: declared here
  859 | RB_OBJ_INFECT(VALUE dst, VALUE src)
      | ^~~~~~~~~~~~~
stringio.c:1304:9: warning: 'RB_OBJ_INFECT' is deprecated: taintedness turned out to be a wrong idea. [-Wdeprecated-declarations]
 1304 |         OBJ_INFECT(ptr->string, str);
      |         ^~~~~~~~~~
/nix/store/r0ypxm1x0jf2v1837j7kcz56kjsc7rkp-ruby-3.3.4/include/ruby-3.3.0/ruby/internal/fl_type.h:859:1: note: declared here
  859 | RB_OBJ_INFECT(VALUE dst, VALUE src)
      | ^~~~~~~~~~~~~
stringio.c:1306:5: warning: 'RB_OBJ_INFECT' is deprecated: taintedness turned out to be a wrong idea. [-Wdeprecated-declarations]
 1306 |     OBJ_INFECT(ptr->string, self);
      |     ^~~~~~~~~~
/nix/store/r0ypxm1x0jf2v1837j7kcz56kjsc7rkp-ruby-3.3.4/include/ruby-3.3.0/ruby/internal/fl_type.h:859:1: note: declared here
  859 | RB_OBJ_INFECT(VALUE dst, VALUE src)
      | ^~~~~~~~~~~~~
stringio.c: In function 'Init_stringio':
stringio.c:1626:50: error: 'rb_cData' undeclared (first use in this function)
 1626 |     VALUE StringIO = rb_define_class("StringIO", rb_cData);
      |                                                  ^~~~~~~~
stringio.c:1626:50: note: each undeclared identifier is reported only once for each function it appears in
make: *** [Makefile:248: stringio.o] Error 1

make failed, exit code 2

Gem files will remain installed in /nix/store/spv5fw4myvfdsr6bjva1x96j9vj8sy2q-ruby3.3-stringio-0.0.2/lib/ruby/gems/3.3.0/gems/stringio-0.0.2 for inspection.
Results logged to /nix/store/spv5fw4myvfdsr6bjva1x96j9vj8sy2q-ruby3.3-stringio-0.0.2/lib/ruby/gems/3.3.0/extensions/x86_64-linux/3.3.0/stringio-0.0.2/gem_make.out
error: builder for '/nix/store/pq9zs860rhcb2q8szs28yc25ax1fbf3j-ruby3.3-stringio-0.0.2.drv' failed with exit code 1;
       last 10 log lines:
       > stringio.c:1626:50: error: 'rb_cData' undeclared (first use in this function)
       >  1626 |     VALUE StringIO = rb_define_class("StringIO", rb_cData);
       >       |                                                  ^~~~~~~~
       > stringio.c:1626:50: note: each undeclared identifier is reported only once for each function it appears in
       > make: *** [Makefile:248: stringio.o] Error 1
       >
       > make failed, exit code 2
       >
       > Gem files will remain installed in /nix/store/spv5fw4myvfdsr6bjva1x96j9vj8sy2q-ruby3.3-stringio-0.0.2/lib/ruby/gems/3.3.0/gems/stringio-0.0.2 for inspection.
       > Results logged to /nix/store/spv5fw4myvfdsr6bjva1x96j9vj8sy2q-ruby3.3-stringio-0.0.2/lib/ruby/gems/3.3.0/extensions/x86_64-linux/3.3.0/stringio-0.0.2/gem_make.out
       For full logs, run 'nix log /nix/store/pq9zs860rhcb2q8szs28yc25ax1fbf3j-ruby3.3-stringio-0.0.2.drv'.
error: 1 dependencies of derivation '/nix/store/km736v1rskkxni4l2gd6i75ilk7fkjpr-evil-winrm.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lilk686fn8zd5169cyigqsvnjjwzb2q1-evil-winrm-3.5.drv' failed to build
```
### Additional context

Add any other context about the problem here.

### Notify maintainers

Missing maintainers inside .nix file.
### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.42, Athena OS, 24.11 (Vicuna), 24.11pre677397.574d1eac1c20`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/340969
