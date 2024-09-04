From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Thunderbird (after 1f7e8091666d506cec7a1384cbbc5f018f2174cb)
Date: Wed, 04 Sep 2024 00:54:31 +0000
Message-ID: <339377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339377
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build nixpkgs/1f7e8091666d506cec7a1384cbbc5f018f2174cb
or even
nixpkgs/af18f598845f59e51d5d979bc6d682b4e5bfc48f

### Build log
```
error: builder for '/nix/store/6jp9pjkx4071ihlxkyj57w3hmk0nf7gy-thunderbird-unwrapped-128.1.1esr.drv' failed with exit code 2;
       last 25 log lines:
       > called `Result::unwrap()` on an `Err` value: "Couldn't parse config file: TOML parse error at line 355, column 1\n    |\n355 | \"Keyframe\" = \"Keyframe\"\n    | ^\nduplicate key `Keyframe` in table `export.rename`\n."
       > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       >
       > make[3]: Entering directory '/build/thunderbird-128.1.1/objdir/intl/bidi'
       > ../../config/nsinstall -R -m 644 'unicode_bidi_ffi_generated.h' '../../dist/include/mozilla/intl'
       > make[3]: Leaving directory '/build/thunderbird-128.1.1/objdir/intl/bidi'
       > make[3]: Entering directory '/build/thunderbird-128.1.1/objdir/dom/origin-trials'
       > ../../config/nsinstall -R -m 644 'origin_trials_ffi_generated.h' '../../dist/include/mozilla'
       > make[3]: Leaving directory '/build/thunderbird-128.1.1/objdir/dom/bindings'
       > make[3]: Leaving directory '/build/thunderbird-128.1.1/objdir/dom/origin-trials'
       > make[3]: Entering directory '/build/thunderbird-128.1.1/objdir/intl/l10n'
       > ../../config/nsinstall -R -m 644 'fluent_ffi_generated.h' '../../dist/include/mozilla/intl'
       > ../../config/nsinstall -R -m 644 'l10nregistry_ffi_generated.h' '../../dist/include/mozilla/intl'
       > ../../config/nsinstall -R -m 644 'localization_ffi_generated.h' '../../dist/include/mozilla/intl'
       > make[3]: Leaving directory '/build/thunderbird-128.1.1/objdir/intl/l10n'
       > make[2]: *** [backend.mk:588: layout/style/.deps/ServoStyleConsts.h.stub] Error 101
       > make[2]: *** Waiting for unfinished jobs....
       > make[4]: Leaving directory '/build/thunderbird-128.1.1/objdir/config/makefiles/xpidl'
       > make[3]: Leaving directory '/build/thunderbird-128.1.1/objdir/xpcom/xpidl'
       > touch ipdl.track
       > make[3]: Leaving directory '/build/thunderbird-128.1.1/objdir/ipc/ipdl'
       > make[2]: Leaving directory '/build/thunderbird-128.1.1/objdir'
       > make[1]: *** [/build/thunderbird-128.1.1/config/recurse.mk:34: export] Error 2
       > make[1]: Leaving directory '/build/thunderbird-128.1.1/objdir'
       > make: *** [/build/thunderbird-128.1.1/config/rules.mk:361: default] Error 2
       For full logs, run 'nix log /nix/store/6jp9pjkx4071ihlxkyj57w3hmk0nf7gy-thunderbird-unwrapped-128.1.1esr.drv'.
```
```
make[3]: Leaving directory '/build/thunderbird-128.1.1/objdir/dom/media'

thread 'main' panicked at src/bindgen/config.rs:1125:34:
called `Result::unwrap()` on an `Err` value: "Couldn't parse config file: TOML parse error at line 355, column 1\n    |\n355 | \"Keyframe\" = \"Ke>
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

make[3]: Entering directory '/build/thunderbird-128.1.1/objdir/intl/bidi'
../../config/nsinstall -R -m 644 'unicode_bidi_ffi_generated.h' '../../dist/include/mozilla/intl'
make[3]: Leaving directory '/build/thunderbird-128.1.1/objdir/intl/bidi'
make[3]: Entering directory '/build/thunderbird-128.1.1/objdir/dom/origin-trials'
../../config/nsinstall -R -m 644 'origin_trials_ffi_generated.h' '../../dist/include/mozilla'
make[3]: Leaving directory '/build/thunderbird-128.1.1/objdir/dom/bindings'
make[3]: Leaving directory '/build/thunderbird-128.1.1/objdir/dom/origin-trials'
make[3]: Entering directory '/build/thunderbird-128.1.1/objdir/intl/l10n'
../../config/nsinstall -R -m 644 'fluent_ffi_generated.h' '../../dist/include/mozilla/intl'
../../config/nsinstall -R -m 644 'l10nregistry_ffi_generated.h' '../../dist/include/mozilla/intl'
../../config/nsinstall -R -m 644 'localization_ffi_generated.h' '../../dist/include/mozilla/intl'
make[3]: Leaving directory '/build/thunderbird-128.1.1/objdir/intl/l10n'
make[2]: *** [backend.mk:588: layout/style/.deps/ServoStyleConsts.h.stub] Error 101
make[2]: *** Waiting for unfinished jobs....
make[4]: Leaving directory '/build/thunderbird-128.1.1/objdir/config/makefiles/xpidl'
make[3]: Leaving directory '/build/thunderbird-128.1.1/objdir/xpcom/xpidl'
touch ipdl.track
make[3]: Leaving directory '/build/thunderbird-128.1.1/objdir/ipc/ipdl'
make[2]: Leaving directory '/build/thunderbird-128.1.1/objdir'
make[1]: *** [/build/thunderbird-128.1.1/config/recurse.mk:34: export] Error 2
make[1]: Leaving directory '/build/thunderbird-128.1.1/objdir'
make: *** [/build/thunderbird-128.1.1/config/rules.mk:361: default] Error 2
```
### Additional context

Add any other context about the problem here.

### Notify maintainers

@hexa

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/339377
