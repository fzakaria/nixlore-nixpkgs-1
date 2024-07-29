From: "slice" <slice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.curl-cffi on `aarch64-darwin`
Date: Mon, 29 Jul 2024 19:34:13 +0000
Message-ID: <320196.c2256748400@nixpkgs.nixlore.dev>
In-Reply-To: <320196@nixpkgs.nixlore.dev>
References: <320196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320196#issuecomment-2256748400
X-GitHub-Login: slice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also running into this.

Nix error message
```
error: builder for '/nix/store/37qyknpbxhhkvn2n85vkpjzyflk7qd3l-python3.12-curl-cffi-0.7.1.drv' failed with exit code 1;
       last 25 log lines:
       > ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.45.3/lib'
       > ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.6.2/lib'
       > ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib'
       > ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-apple-framework-SystemConfiguration-11.0.0/lib'
       > ld: warning: directory not found for option '-L/nix/store/990mx84pafvb0d9bd79xlcpnabn2zj4z-tzdata-2024a/lib'
       > ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.23/lib'
       > ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.2p10/lib'
       > ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib'
       > ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.6.2/lib'
       > ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.4.6/lib'
       > ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.0/lib'
       > ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.4.20221231/lib'
       > ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.0.14/lib'
       > ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.45.3/lib'
       > ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.6.2/lib'
       > ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib'
       > ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-apple-framework-SystemConfiguration-11.0.0/lib'
       > ld: warning: directory not found for option '-L/nix/store/990mx84pafvb0d9bd79xlcpnabn2zj4z-tzdata-2024a/lib'
       > ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.23/lib'
       > ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.2p10/lib'
       > /nix/store/k8mrxviw965lv59hqbln3297jwfffm2w-clang-wrapper-16.0.6/bin/ld: line 269: 52822 Killed: 9               /nix/store/y627qxz7qhscidi7c0r2lzzcd0pwg71z-cctools-binutils-darwin-973.0.1/bin/ld @<(printf "%q\n" ${extraBefore+"${extraBefore[@]}"} ${params+"${params[@]}"} ${extraAfter+"${extraAfter[@]}"})
       > clang-16: error: linker command failed with exit code 137 (use -v to see invocation)
       > error: command '/nix/store/k8mrxviw965lv59hqbln3297jwfffm2w-clang-wrapper-16.0.6/bin/clang' failed with exit code 1
       >
       > ERROR Backend subprocess exited when trying to invoke build_wheel
       For full logs, run 'nix log /nix/store/37qyknpbxhhkvn2n85vkpjzyflk7qd3l-python3.12-curl-cffi-0.7.1.drv'.
error: 1 dependencies of derivation '/nix/store/zlrr7qlg6j82kg9f4syjhnwdma8hlp2f-yt-dlp-2024.7.25.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rdrlkx51cf3f4mlx7d6q7hl0way542mb-gallery-dl-1.27.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/569r7kw5fi3knf1yg87hdcy8hbzvqvn2-home-manager-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wrn216kva86vggk1b7fdsrv9khz3d3sa-home-manager-fonts.drv' failed to build
error: 1 dependencies of derivation '/nix/store/w794x2zki4j5yjy87vznmnjilr3x3068-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bwjp4yw0b56dy7zdy2arxzhbnbkv26iz-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7h8n9z39c7x7yaa7hzrz77wgpsmr0zm7-yt-dlp-2024.7.25-fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/r1gngidlbgriixg3v7xrk7p7xjk5xw9r-home-manager-generation.drv' failed to build
```
`nix-shell -p nix-info --run "nix-info -m"`
```
fetching path input 'path:/nix/store/np6vh95pfmrkb4xrb66vx5nb2i01aavy-source'
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.5.0, macOS 14.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.90.0-pre20240710-2a4376b`
 - nixpkgs: `/nix/store/np6vh95pfmrkb4xrb66vx5nb2i01aavy-source`
```
If I look in Console I can see this, which seems relevant:
```
default	12:24:23.158890-0700	kernel		<Missing Description>	clang-16[52806] triggered unnest of range 0x1ea000000->0x1ec000000 of DYLD shared region in VM map 0xed73514a5fd98db7. While not abnormal for debuggers, this increases system memory footprint until the target exits.
default	12:24:23.308118-0700	kernel		<Missing Description>	clang-16[52810] triggered unnest of range 0x1ea000000->0x1ec000000 of DYLD shared region in VM map 0xed73514a5fd98db7. While not abnormal for debuggers, this increases system memory footprint until the target exits.
default	12:24:23.371443-0700	kernel		<Missing Description>	CODE SIGNING: cs_invalid_page(0x1009c0000): p=52822[ld] final status 0x23000200, denying page sending SIGKILL
default	12:24:23.371453-0700	kernel		<Missing Description>	CODE SIGNING: process 52822[ld]: rejecting invalid page at address 0x1009c0000 from offset 0x0 in file "/nix/store/v049i73alba9nl97jbnk75mh70k84iaj-curl-impersonate-chrome-0.6.1/lib/libcurl-impersonate-chrome.4.dylib" (cs_mtime:1.0 == mtime:1.0) (signed:1 validated:1 tainted:1 nx:0 wpmapped:0 dirty:0 depth:0)
```
I'm not too familiar with what exactly is going on here, but if `libcurl-impersonate-chrome.4.dylib` is being loaded in at runtime then macOS will perform a set of library validation, as part of [the "Hardened Runtime" system](https://developer.apple.com/documentation/security/hardened_runtime?language=objc). (Assuming it's enabled.)

`/nix/store/v049i73alba9nl97jbnk75mh70k84iaj-curl-impersonate-chrome-0.6.1/lib/libcurl-impersonate-chrome.4.dylib` does have an embedded code signature…
```
$ codesign -d -vvv /nix/store/v049i73alba9nl97jbnk75mh70k84iaj-curl-impersonate-chrome-0.6.1/lib/libcurl-impersonate-chrome.4.dylib
Executable=/nix/store/v049i73alba9nl97jbnk75mh70k84iaj-curl-impersonate-chrome-0.6.1/lib/libcurl-impersonate-chrome.4.dylib
Identifier=libcurl-impersonate-chrome.4.dylib
Format=Mach-O thin (arm64)
CodeDirectory v=20400 size=25339 flags=0x2(adhoc) hashes=786+2 location=embedded
Hash type=sha256 size=32
CandidateCDHash sha256=93d471282d7dcc5d11cdae814e1f902bfba63bb0
CandidateCDHashFull sha256=93d471282d7dcc5d11cdae814e1f902bfba63bb0f09160f364279b4f12c0dfd8
Hash choices=sha256
CMSDigest=93d471282d7dcc5d11cdae814e1f902bfba63bb0f09160f364279b4f12c0dfd8
CMSDigestType=2
CDHash=93d471282d7dcc5d11cdae814e1f902bfba63bb0
Signature=adhoc
Info.plist=not bound
TeamIdentifier=not set
Sealed Resources=none
Internal requirements count=0 size=12
```
…but it's invalid:
```
$ codesign --verify -vvv /nix/store/v049i73alba9nl97jbnk75mh70k84iaj-curl-impersonate-chrome-0.6.1/lib/libcurl-impersonate-chrome.4.dylib
/nix/store/v049i73alba9nl97jbnk75mh70k84iaj-curl-impersonate-chrome-0.6.1/lib/libcurl-impersonate-chrome.4.dylib: invalid signature (code or signature have been modified)
In architecture: arm64
```
I'm not sure why it's being loaded into the linker's address space though. cc @reckenrode
