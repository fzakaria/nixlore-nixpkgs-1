From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libfm
Date: Fri, 27 Dec 2024 16:03:25 +0000
Message-ID: <368573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368573
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:
```console
$ nix build github:nixos/nixpkgs#libfm
```
## Build log

Build Log
```console
$ nix build github:nixos/nixpkgs#libfm
error: builder for '/nix/store/jh1i9yz23sa8wgyamdcvd8drkf7g4rbz-libfm-1.3.2.drv' failed with exit code 2;
       last 25 log lines:
       >       |               ^~~~~~~~~~~~~~~~~~~~~~
       > action.c:933:42: note: expected 'gpointer' {aka 'void *'} but argument is of type 'gconstpointer' {aka 'const void *'}
       >   933 | static gpointer _g_object_ref0 (gpointer self) {
       >       |                                 ~~~~~~~~~^~~~
       > action.c: In function 'fm_load_all_actions':
       > action.c:2050:25: error: assignment to 'gchar **' {aka 'char **'} from incompatible pointer type 'const gchar * const*' {aka 'const char * const*'} [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
       >  2050 |         _tmp2_ = _tmp1_ = g_get_system_data_dirs ();
       >       |                         ^
       > condition.c: In function 'fm_file_action_condition_match_folder':
       > condition.c:1348:33: warning: 'g_pattern_match_string' is deprecated: Use 'g_pattern_spec_match_string' instead [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
       >  1348 |                                 _tmp16_ = g_pattern_match_string (_tmp14_, _tmp15_);
       >       |                                 ^~~~~~~
       > /nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib/gpattern.h:57:15: note: declared here
       >    57 | gboolean      g_pattern_match_string   (GPatternSpec *pspec,
       >       |               ^~~~~~~~~~~~~~~~~~~~~~
       > make[4]: *** [Makefile:554: libfmactions_la-action.lo] Error 1
       > make[4]: *** Waiting for unfinished jobs....
       > make[4]: Leaving directory '/build/libfm-1.3.2/src/actions'
       > make[3]: *** [Makefile:2901: all-recursive] Error 1
       > make[3]: Leaving directory '/build/libfm-1.3.2/src'
       > make[2]: *** [Makefile:1261: all] Error 2
       > make[2]: Leaving directory '/build/libfm-1.3.2/src'
       > make[1]: *** [Makefile:569: all-recursive] Error 1
       > make[1]: Leaving directory '/build/libfm-1.3.2'
       > make: *** [Makefile:471: all] Error 2
       For full logs, run 'nix log /nix/store/jh1i9yz23sa8wgyamdcvd8drkf7g4rbz-libfm-1.3.2.drv'.
```
## Additional context
```console
$ nix why-depends --derivation .#nixosConfigurations.framework.config.system.build.toplevel .#nixosConfigurations.framework.pkgs.libfm
/nix/store/wa33ldjyf89ayra0g3985nfxyqzb1jyw-nixos-system-framework-25.05.20241227.7cc0bff.drv
└───/nix/store/qv2vx19sg72bk5psrs35wfds4vyvkc71-system-path.drv
    └───/nix/store/nncblm8mb4d51havrvzzjczdsqmvib6h-xdg-desktop-portal-lxqt-1.1.0.drv
        └───/nix/store/skl4hc6cva1hmy87s0s6g0h75yhqgisl-libfm-qt-2.1.0.drv
            └───/nix/store/jh1i9yz23sa8wgyamdcvd8drkf7g4rbz-libfm-1.3.2.drv
```
## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.66, NixOS, 25.05 (Warbler), 25.05.20241219.d70bd19`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/8fwsiv0hd7nw1brkvka0jf1frk3m7qkr-source`

## Notify maintainers

@ttuegel

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368573
