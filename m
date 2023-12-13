From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rustfmt broken on macOS Darwin with Library not loaded: @rpath/librustc_driver-fd9e092a1dc273d5.dylib
Date: Wed, 13 Dec 2023 07:52:28 +0000
Message-ID: <273920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273920
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

rustfmt is broken on macOS.

### Steps To Reproduce
```
$ nix shell github:NixOS/nixpkgs/120a26f8ce32ac2bdc0e49a9fed830b7446416b4#rustfmt   
$ rustfmt
dyld[5882]: Library not loaded: @rpath/librustc_driver-fd9e092a1dc273d5.dylib
  Referenced from: <774D4B03-B253-3815-924D-F0C9E4D55A23> /nix/store/2kffhdn8xlk1s7zjxgbw5x3447n4dd70-rustfmt-1.74.0/bin/rustfmt
  Reason: tried: '/nix/store/i2q9ff0fpgr20zza6kr6nlpki6mn43if-rustc-wrapper-1.74.0/lib/librustc_driver-fd9e092a1dc273d5.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/i2q9ff0fpgr20zza6kr6nlpki6mn43if-rustc-wrapper-1.74.0/lib/librustc_driver-fd9e092a1dc273d5.dylib' (no such file), '/nix/store/i2q9ff0fpgr20zza6kr6nlpki6mn43if-rustc-wrapper-1.74.0/lib/librustc_driver-fd9e092a1dc273d5.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/i2q9ff0fpgr20zza6kr6nlpki6mn43if-rustc-wrapper-1.74.0/lib/librustc_driver-fd9e092a1dc273d5.dylib' (no such file), '/usr/local/lib/librustc_driver-fd9e092a1dc273d5.dylib' (no such file), '/usr/lib/librustc_driver-fd9e092a1dc273d5.dylib' (no such file, not in dyld cache)
zsh: abort      rustfmt
```
Here's the output of `otool` if it's helpful:
```
$ otool -L `which rustfmt`
/nix/store/2kffhdn8xlk1s7zjxgbw5x3447n4dd70-rustfmt-1.74.0/bin/rustfmt:
	@rpath/librustc_driver-fd9e092a1dc273d5.dylib (compatibility version 0.0.0, current version 0.0.0)
	@rpath/libstd-03c53b54a0b1f97d.dylib (compatibility version 0.0.0, current version 0.0.0)
	/nix/store/a78xnmg223s3iffja69ydg6sswbwd3i3-libiconv-50/lib/libiconv.dylib (compatibility version 7.0.0, current version 7.0.0)
	/nix/store/z4by244ay1bc3axm8m4816jywfhf2v5w-zlib-1.3/lib/libz.dylib (compatibility version 1.0.0, current version 1.3.0)
	/nix/store/xnvy5pf8v1fa5jac1mxhg21f03n1gk2g-llvm-16.0.6-lib/lib/libLLVM.dylib (compatibility version 1.0.0, current version 16.0.6)
	/nix/store/p5wr7bxrs2naa4rwy9sqs19rljr7g7qh-libcxx-16.0.6/lib/libc++.1.0.dylib (compatibility version 1.0.0, current version 1.0.0)
	/usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1292.60.1)
	/System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation (compatibility version 150.0.0, current version 1770.255.0)
```
### Expected behavior

rustfmt should run without crashing =)

### Additional context

This feels like a recurrence of https://github.com/NixOS/nixpkgs/pull/231078

### Notify maintainers

@globin @basvandijk

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.2.0, macOS 14.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/vf6skxhiqknlnqcxh8n4z2jldzzpb171-source`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/273920
