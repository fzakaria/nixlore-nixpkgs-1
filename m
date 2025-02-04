From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: anystyle-cli
Date: Tue, 04 Feb 2025 02:11:07 +0000
Message-ID: <379234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379234
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Just try to build it with a version of nixpkgs-unstable  from the last two months

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/job/nixpkgs/staging-next/anystyle-cli.x86_64-linux

### Relevant log output

```console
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
  Bin dir: /nix/store/lzcr3w2zfbvzivy2z69m6wmksbi2x6gc-ruby3.3-lmdb-0.5.3/lib/ruby/gems/3.3.0/bin
  Gem home: /nix/store/lzcr3w2zfbvzivy2z69m6wmksbi2x6gc-ruby3.3-lmdb-0.5.3/lib/ruby/gems/3.3.0
  Plugins dir: /nix/store/lzcr3w2zfbvzivy2z69m6wmksbi2x6gc-ruby3.3-lmdb-0.5.3/lib/ruby/gems/3.3.0/plugins
Building native extensions. This could take a while...
ERROR:  Error installing /nix/store/dmc05gghhmbphcy00l27n4xp0j62drkb-lmdb-0.5.3.gem:
        ERROR: Failed to build gem native extension.

    current directory: /nix/store/lzcr3w2zfbvzivy2z69m6wmksbi2x6gc-ruby3.3-lmdb-0.5.3/lib/ruby/gems/3.3.0/gems/lmdb-0.5.3/ext/lmdb_ext
/nix/store/8ry3p8gy8i8dszplgpvj6gnqb37sl73y-ruby-3.3.6/bin/ruby extconf.rb
checking for lmdb.h... no
checking for limits.h... yes
checking for string.h... yes
checking for stdlib.h... yes
checking for errno.h... yes
checking for sys/types.h... yes
checking for assert.h... yes
checking for ruby.h... yes
checking for rb_funcall_passing_block()... yes
checking for rb_thread_call_without_gvl2()... yes
creating extconf.h
creating Makefile

current directory: /nix/store/lzcr3w2zfbvzivy2z69m6wmksbi2x6gc-ruby3.3-lmdb-0.5.3/lib/ruby/gems/3.3.0/gems/lmdb-0.5.3/ext/lmdb_ext
make DESTDIR\= sitearchdir\=./.gem.20250204-30-tevq3 sitelibdir\=./.gem.20250204-30-tevq3 clean

current directory: /nix/store/lzcr3w2zfbvzivy2z69m6wmksbi2x6gc-ruby3.3-lmdb-0.5.3/lib/ruby/gems/3.3.0/gems/lmdb-0.5.3/ext/lmdb_ext
make DESTDIR\= sitearchdir\=./.gem.20250204-30-tevq3 sitelibdir\=./.gem.20250204-30-tevq3
compiling lmdb_ext.c
lmdb_ext.c: In function 'environment_new':
lmdb_ext.c:516:46: error: passing argument 2 of 'rb_hash_foreach' from incompatible pointer type [-Wincompatible-pointer-types]
  516 |                 rb_hash_foreach(option_hash, environment_options, (VALUE)&options);
      |                                              ^~~~~~~~~~~~~~~~~~~
      |                                              |
      |                                              int (*)(VALUE,  VALUE,  EnvironmentOptions *) {aka int (*)(long unsigned int,  long unsigned int,  EnvironmentOptions *)}
In file included from /nix/store/8ry3p8gy8i8dszplgpvj6gnqb37sl73y-ruby-3.3.6/include/ruby-3.3.0/ruby/internal/scan_args.h:37,
                 from /nix/store/8ry3p8gy8i8dszplgpvj6gnqb37sl73y-ruby-3.3.6/include/ruby-3.3.0/ruby/ruby.h:46,
                 from /nix/store/8ry3p8gy8i8dszplgpvj6gnqb37sl73y-ruby-3.3.6/include/ruby-3.3.0/ruby.h:38,
                 from lmdb_ext.h:4,
                 from lmdb_ext.c:1:
/nix/store/8ry3p8gy8i8dszplgpvj6gnqb37sl73y-ruby-3.3.6/include/ruby-3.3.0/ruby/internal/intern/hash.h:83:40: note: expected 'int (*)(VALUE,  VALUE,  VALUE)' {aka 'int (*)(long unsigned int,  long u>
   83 | void rb_hash_foreach(VALUE hash, int (*func)(VALUE key, VALUE val, VALUE arg), VALUE arg);
      |                                  ~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
lmdb_ext.c: In function 'environment_database':
lmdb_ext.c:791:46: error: passing argument 2 of 'rb_hash_foreach' from incompatible pointer type [-Wincompatible-pointer-types]
  791 |                 rb_hash_foreach(option_hash, database_flags, (VALUE)&flags);
      |                                              ^~~~~~~~~~~~~~
      |                                              |
      |                                              int (*)(VALUE,  VALUE,  int *) {aka int (*)(long unsigned int,  long unsigned int,  int *)}
/nix/store/8ry3p8gy8i8dszplgpvj6gnqb37sl73y-ruby-3.3.6/include/ruby-3.3.0/ruby/internal/intern/hash.h:83:40: note: expected 'int (*)(VALUE,  VALUE,  VALUE)' {aka 'int (*)(long unsigned int,  long u>
   83 | void rb_hash_foreach(VALUE hash, int (*func)(VALUE key, VALUE val, VALUE arg), VALUE arg);
      |                                  ~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
lmdb_ext.c: In function 'database_put':
lmdb_ext.c:977:46: error: passing argument 2 of 'rb_hash_foreach' from incompatible pointer type [-Wincompatible-pointer-types]
  977 |                 rb_hash_foreach(option_hash, database_put_flags, (VALUE)&flags);
      |                                              ^~~~~~~~~~~~~~~~~~
      |                                              |
      |                                              int (*)(VALUE,  VALUE,  int *) {aka int (*)(long unsigned int,  long unsigned int,  int *)}
/nix/store/8ry3p8gy8i8dszplgpvj6gnqb37sl73y-ruby-3.3.6/include/ruby-3.3.0/ruby/internal/intern/hash.h:83:40: note: expected 'int (*)(VALUE,  VALUE,  VALUE)' {aka 'int (*)(long unsigned int,  long u>
   83 | void rb_hash_foreach(VALUE hash, int (*func)(VALUE key, VALUE val, VALUE arg), VALUE arg);
      |                                  ~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
lmdb_ext.c: In function 'cursor_put':
lmdb_ext.c:1365:46: error: passing argument 2 of 'rb_hash_foreach' from incompatible pointer type [-Wincompatible-pointer-types]
 1365 |                 rb_hash_foreach(option_hash, cursor_put_flags, (VALUE)&flags);
      |                                              ^~~~~~~~~~~~~~~~
      |                                              |
      |                                              int (*)(VALUE,  VALUE,  int *) {aka int (*)(long unsigned int,  long unsigned int,  int *)}
/nix/store/8ry3p8gy8i8dszplgpvj6gnqb37sl73y-ruby-3.3.6/include/ruby-3.3.0/ruby/internal/intern/hash.h:83:40: note: expected 'int (*)(VALUE,  VALUE,  VALUE)' {aka 'int (*)(long unsigned int,  long u>
   83 | void rb_hash_foreach(VALUE hash, int (*func)(VALUE key, VALUE val, VALUE arg), VALUE arg);
      |                                  ~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
lmdb_ext.c: In function 'cursor_delete':
lmdb_ext.c:1407:46: error: passing argument 2 of 'rb_hash_foreach' from incompatible pointer type [-Wincompatible-pointer-types]
 1407 |                 rb_hash_foreach(option_hash, cursor_delete_flags, (VALUE)&flags);
      |                                              ^~~~~~~~~~~~~~~~~~~
      |                                              |
      |                                              int (*)(VALUE,  VALUE,  int *) {aka int (*)(long unsigned int,  long unsigned int,  int *)}
/nix/store/8ry3p8gy8i8dszplgpvj6gnqb37sl73y-ruby-3.3.6/include/ruby-3.3.0/ruby/internal/intern/hash.h:83:40: note: expected 'int (*)(VALUE,  VALUE,  VALUE)' {aka 'int (*)(long unsigned int,  long u>
   83 | void rb_hash_foreach(VALUE hash, int (*func)(VALUE key, VALUE val, VALUE arg), VALUE arg);
      |                                  ~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
make: *** [Makefile:248: lmdb_ext.o] Error 1

make failed, exit code 2

Gem files will remain installed in /nix/store/lzcr3w2zfbvzivy2z69m6wmksbi2x6gc-ruby3.3-lmdb-0.5.3/lib/ruby/gems/3.3.0/gems/lmdb-0.5.3 for inspection.
Results logged to /nix/store/lzcr3w2zfbvzivy2z69m6wmksbi2x6gc-ruby3.3-lmdb-0.5.3/lib/ruby/gems/3.3.0/extensions/x86_64-linux/3.3.0/lmdb-0.5.3/gem_make.out
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.5, NixOS, 25.05 (Warbler), 25.05.20241219.d70bd19`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"home-manager, nixos, nixpkgs"`
 - channels(spacekitteh): `"nixpkgs"`
 - nixpkgs: `/home/spacekitteh/.nix-defexpr/channels/nixpkgs`

### Notify maintainers

@SCOTT-HAMILTON 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/379234
