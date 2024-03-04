From: "ssidorenko" <ssidorenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: clamav (x86_64-darwin)
Date: Mon, 04 Mar 2024 09:23:38 +0000
Message-ID: <293195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293195
X-GitHub-Login: ssidorenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build clamav on x86_64-darwin (Mac OS Ventura 13.5.2)

### Build log

```
✗ nix shell nixpkgs#clamav
warning: ignoring untrusted substituter 'https://devenv.cachix.org', you are not a trusted user.
Run `man nix.conf` for more information on the `substituters` configuration option.
warning: ignoring untrusted substituter 'https://devenv.cachix.org', you are not a trusted user.
Run `man nix.conf` for more information on the `substituters` configuration option.
error: builder for '/nix/store/8bnhm0flrlldhgqiywixbdm3nk5sf679-clamav-1.3.0.drv' failed with exit code 2;
       last 25 log lines:
       > In file included from /nix/store/s1cgr47ik0j2dfl51w1blpxjqafi4pph-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSBundle.h:6:
       > /nix/store/s1cgr47ik0j2dfl51w1blpxjqafi4pph-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSString.h:135:1: error: function cannot return function type 'NSComparisonResult' (aka 'int (int)')
       > - (NSComparisonResult)compare:(NSString *)string;
       > ^
       > /nix/store/s1cgr47ik0j2dfl51w1blpxjqafi4pph-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSString.h:136:1: error: function cannot return function type 'NSComparisonResult' (aka 'int (int)')
       > - (NSComparisonResult)compare:(NSString *)string options:(NSStringCompareOptions)mask;
       > ^
       > /nix/store/s1cgr47ik0j2dfl51w1blpxjqafi4pph-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSString.h:137:1: error: function cannot return function type 'NSComparisonResult' (aka 'int (int)')
       > - (NSComparisonResult)compare:(NSString *)string options:(NSStringCompareOptions)mask range:(NSRange)rangeOfReceiverToCompare;
       > ^
       > /nix/store/s1cgr47ik0j2dfl51w1blpxjqafi4pph-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSString.h:138:1: error: function cannot return function type 'NSComparisonResult' (aka 'int (int)')
       > - (NSComparisonResult)compare:(NSString *)string options:(NSStringCompareOptions)mask range:(NSRange)rangeOfReceiverToCompare locale:(nullable id)locale; // locale arg used to be a dictionary pre-Leopard. We now accept NSLocale. Assumes the current locale if non-nil and non-NSLocale. nil continues to mean canonical compare, which doesn't depend on user's locale choice.
       > ^
       > /nix/store/s1cgr47ik0j2dfl51w1blpxjqafi4pph-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSString.h:139:1: error: function cannot return function type 'NSComparisonResult' (aka 'int (int)')
       > - (NSComparisonResult)caseInsensitiveCompare:(NSString *)string;
       > ^
       > /nix/store/s1cgr47ik0j2dfl51w1blpxjqafi4pph-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSString.h:140:1: error: function cannot return function type 'NSComparisonResult' (aka 'int (int)')
       > - (NSComparisonResult)localizedCompare:(NSString *)string;
       > ^
       > fatal error: too many errors emitted, stopping now [-ferror-limit=]
       > [ 85%] Built target check_fpu_endian
       > 20 errors generated.
       > make[2]: *** [common/CMakeFiles/common.dir/build.make:216: common/CMakeFiles/common.dir/mac/cert_util_mac.m.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:1583: common/CMakeFiles/common.dir/all] Error 2
       > make: *** [Makefile:166: all] Error 2
       For full logs, run 'nix-store -l /nix/store/8bnhm0flrlldhgqiywixbdm3nk5sf679-clamav-1.3.0.drv'.
```

### Additional context

It worked OK on aarch64-darwin

### Notify maintainers

@robberer @qknight @globin

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
nix-shell -p nix-info --run "nix-info -m"
warning: ignoring untrusted substituter 'https://devenv.cachix.org', you are not a trusted user.
Run `man nix.conf` for more information on the `substituters` configuration option.
these 19 paths will be fetched (133.01 MiB download, 821.64 MiB unpacked):
  /nix/store/fb6fhz25hva0gyazfxiqd295dspqpm6h-DarwinTools-1
  /nix/store/7qfpfvn7smkspvcd9apb0kx5fvid6ymi-binutils-2.40
  /nix/store/8x7zpcx2p6fs61mjb48gkqq7g7makbxh-binutils-2.40-lib
  /nix/store/yz36h2naa326338ncq056gqz8dpfk5fk-cctools-binutils-darwin-16.0.6-973.0.1
  /nix/store/hxdxgfpgdlph028ln5h2jirpw8dgihrm-cctools-binutils-darwin-wrapper-16.0.6-973.0.1
  /nix/store/4c4myr0rvz13gwjhhpgqz46nk9ldvsi9-cctools-llvm-16.0.6-973.0.1
  /nix/store/cbr6yj45cvx9fd7d26cwgg9a0xl2ag7l-cctools-port-973.0.1
  /nix/store/8z8dx9d509nfqj2knccsm9xl4g8hy37j-clang-16.0.6
  /nix/store/9bi45sw4fpambgnkakixzl19lpv3ywnz-clang-16.0.6-lib
  /nix/store/9zmsrxb7nbf3y7pz42968x4iw6536gil-clang-wrapper-16.0.6
  /nix/store/vn860x94hxgnqi1163aw2ip963f3jnaq-expand-response-params
  /nix/store/6dppzsk8f18lgi9r7q0wn1r3mxm4y5sn-libtapi-1100.0.11
  /nix/store/6jra3habicw5kh45wx95z1xn6rnkwdgg-libxml2-2.12.4
  /nix/store/r1gmq4crirfjihhgsrzj9pa6mn1k71hx-lld-16.0.6
  /nix/store/yma0nrw6x6vr7yhr8j9bv9lhicfvxkxa-llvm-16.0.6
  /nix/store/jpkg854b8nn3zg44r8575qlzf0kv5g0d-llvm-16.0.6-lib
  /nix/store/xbrz1bk0265h4zva1c98fnfjc1zm5zap-llvm-binutils-16.0.6
  /nix/store/5v9pzmmnphk1hpwnn4xnpirv1n88n43b-nix-info
  /nix/store/3jfs2509ipygw5qbd5yaawmnrmx7xh8n-stdenv-darwin
copying path '/nix/store/fb6fhz25hva0gyazfxiqd295dspqpm6h-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/vn860x94hxgnqi1163aw2ip963f3jnaq-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/6jra3habicw5kh45wx95z1xn6rnkwdgg-libxml2-2.12.4' from 'https://cache.nixos.org'...
copying path '/nix/store/8x7zpcx2p6fs61mjb48gkqq7g7makbxh-binutils-2.40-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/6dppzsk8f18lgi9r7q0wn1r3mxm4y5sn-libtapi-1100.0.11' from 'https://cache.nixos.org'...
copying path '/nix/store/5v9pzmmnphk1hpwnn4xnpirv1n88n43b-nix-info' from 'https://cache.nixos.org'...
copying path '/nix/store/7qfpfvn7smkspvcd9apb0kx5fvid6ymi-binutils-2.40' from 'https://cache.nixos.org'...
copying path '/nix/store/jpkg854b8nn3zg44r8575qlzf0kv5g0d-llvm-16.0.6-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/cbr6yj45cvx9fd7d26cwgg9a0xl2ag7l-cctools-port-973.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/r1gmq4crirfjihhgsrzj9pa6mn1k71hx-lld-16.0.6' from 'https://cache.nixos.org'...
copying path '/nix/store/yma0nrw6x6vr7yhr8j9bv9lhicfvxkxa-llvm-16.0.6' from 'https://cache.nixos.org'...
copying path '/nix/store/9bi45sw4fpambgnkakixzl19lpv3ywnz-clang-16.0.6-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/xbrz1bk0265h4zva1c98fnfjc1zm5zap-llvm-binutils-16.0.6' from 'https://cache.nixos.org'...
copying path '/nix/store/8z8dx9d509nfqj2knccsm9xl4g8hy37j-clang-16.0.6' from 'https://cache.nixos.org'...
copying path '/nix/store/4c4myr0rvz13gwjhhpgqz46nk9ldvsi9-cctools-llvm-16.0.6-973.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/yz36h2naa326338ncq056gqz8dpfk5fk-cctools-binutils-darwin-16.0.6-973.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/hxdxgfpgdlph028ln5h2jirpw8dgihrm-cctools-binutils-darwin-wrapper-16.0.6-973.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/9zmsrxb7nbf3y7pz42968x4iw6536gil-clang-wrapper-16.0.6' from 'https://cache.nixos.org'...
copying path '/nix/store/3jfs2509ipygw5qbd5yaawmnrmx7xh8n-stdenv-darwin' from 'https://cache.nixos.org'...
 - system: `"x86_64-darwin"`
 - host os: `Darwin 22.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.20.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/293195
