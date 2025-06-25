From: "JyJyJcr" <JyJyJcr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clang-wrapper: cannot treat non-ASCII path correctly with locale env `LC_ALL=C`
Date: Wed, 25 Jun 2025 04:41:31 +0000
Message-ID: <419771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419771
X-GitHub-Login: JyJyJcr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When locale environment variable set to `LC_ALL=C`, wrapped clang mistreats non-ascii paths.

It seems clang-wrapper script fails to pass octal escaped string to the naked compiler/linker.

Example: File name `あ.c` is escaped into `\343\201\202.c`, but the compiler/linker receives `$343201202.c`.

### Steps to reproduce

```sh
nix-shell -p clang
echo 'int main(){}' > a.c
cp a.c あ.c
LC_ALL=C clang あ.c # fail with the msg `clang: error: no such file or directory: '$343201202.c'`
LC_ALL=C clang a.c -o あ.x # generate wrong name binary `$343201202.x`
```

### Expected behaviour

The compilation must succeed and generate the correct name binary.

### Screenshots

See log output.

### Relevant log output

```console
> NIX_DEBUG=1 LC_ALL=C cc あ.c
NIX_DEBUG=1 LC_ALL=C cc あ.c
HARDENING: disabled flags: pacret pie stackclashprotection fortify3 shadowstack strictflexarrays3 strictflexarrays1 nostrictaliasing trivialautovarinit
HARDENING: Is active (not completely disabled with "all" flag)
HARDENING: enabling pic
HARDENING: enabling format
HARDENING: enabling zerocallusedregs
HARDENING: enabling stackprotector
HARDENING: enabling fortify
HARDENING: enabling strictoverflow
extra flags before to /nix/store/702wr5c2h7z8r6nhl7sjrw5d0af9xbdv-clang-19.1.7/bin/clang:
  -fPIC
  -Wformat
  -Wformat-security
  -Werror=format-security
  -fzero-call-used-regs=used-gpr
  -fstack-protector-strong
  --param
  ssp-buffer-size=4
  -O2
  -U_FORTIFY_SOURCE
  -fwrapv
  -mmacos-version-min=11.3
  -fno-omit-frame-pointer
  -mno-omit-leaf-frame-pointer
  -target
  arm64-apple-darwin
original flags to /nix/store/702wr5c2h7z8r6nhl7sjrw5d0af9xbdv-clang-19.1.7/bin/clang:
  $'\343\201\202.c'
extra flags after to /nix/store/702wr5c2h7z8r6nhl7sjrw5d0af9xbdv-clang-19.1.7/bin/clang:
  -U_FORTIFY_SOURCE
  -D_FORTIFY_SOURCE=2
  -B/nix/store/3fsansvv4fm3q1dcbf27zwh8c0pq81zh-libSystem-B/lib/
  -idirafter
  /nix/store/3fsansvv4fm3q1dcbf27zwh8c0pq81zh-libSystem-B/include
  -B/nix/store/fpiz9gffvx62c3ffkpiwdjbg394j011v-clang-19.1.7-lib/lib
  -resource-dir=/nix/store/1g645wydyvns7dy8gy27dq0n3rbkd712-clang-wrapper-19.1.7/resource-root
  -frandom-seed=s0g795mp0l
  -isystem
  /nix/store/h3ciy33gp08hqxrcmzlhyvc5cnbykj4z-libcxx-19.1.7-dev/include
  -isystem
  /nix/store/dfw51rycwq21b1q70wsq1b3iq9i0nqvs-compiler-rt-libc-19.1.7-dev/include
  -isystem
  /nix/store/6sshh5ajg1wxsvqyk2xmz0pcl4ygy0jj-libiconv-109-dev/include
  -isystem
  /nix/store/0dyiwmgrw78iaq982j4hz9ww5yapn959-libresolv-83-dev/include
  -isystem
  /nix/store/j23g27yrl45xvpp9rkkmyg1zm94nvb4m-libsbuf-14.1.0-dev/include
  -isystem
  /nix/store/jw3cb6lf59jiaxgrzai80pifyxafr130-cups-headers-2.4.11/include
  -isystem
  /nix/store/h3ciy33gp08hqxrcmzlhyvc5cnbykj4z-libcxx-19.1.7-dev/include
  -isystem
  /nix/store/dfw51rycwq21b1q70wsq1b3iq9i0nqvs-compiler-rt-libc-19.1.7-dev/include
  -isystem
  /nix/store/6sshh5ajg1wxsvqyk2xmz0pcl4ygy0jj-libiconv-109-dev/include
  -isystem
  /nix/store/0dyiwmgrw78iaq982j4hz9ww5yapn959-libresolv-83-dev/include
  -isystem
  /nix/store/j23g27yrl45xvpp9rkkmyg1zm94nvb4m-libsbuf-14.1.0-dev/include
  -isystem
  /nix/store/jw3cb6lf59jiaxgrzai80pifyxafr130-cups-headers-2.4.11/include
  -L/nix/store/89dycbirpb9j8ckz74xwa0r2b4n82d0x-libcxx-19.1.7/lib
  -L/nix/store/fk6y5qwgl4p3mr8j6zb5xkvlbz4s5s0q-compiler-rt-libc-19.1.7/lib
  -L/nix/store/vh87hyvf719ma4nv00blnx4sxm4wd58g-libiconv-109/lib
  -L/nix/store/ml7rlz2qfk7dpkg02af2gx7x97wzckcg-libresolv-83/lib
  -L/nix/store/xs3q3v1wsvmwbsahax12f3mzan0jyagc-libsbuf-14.1.0/lib
  -L/nix/store/cwf4k38ryf3yb97h98jvlsa6s0nqv0g0-libutil-72/lib
  -L/nix/store/89dycbirpb9j8ckz74xwa0r2b4n82d0x-libcxx-19.1.7/lib
  -L/nix/store/fk6y5qwgl4p3mr8j6zb5xkvlbz4s5s0q-compiler-rt-libc-19.1.7/lib
  -L/nix/store/vh87hyvf719ma4nv00blnx4sxm4wd58g-libiconv-109/lib
  -L/nix/store/ml7rlz2qfk7dpkg02af2gx7x97wzckcg-libresolv-83/lib
  -L/nix/store/xs3q3v1wsvmwbsahax12f3mzan0jyagc-libsbuf-14.1.0/lib
  -L/nix/store/cwf4k38ryf3yb97h98jvlsa6s0nqv0g0-libutil-72/lib
  -L/nix/store/3fsansvv4fm3q1dcbf27zwh8c0pq81zh-libSystem-B/lib
  -L/nix/store/fpiz9gffvx62c3ffkpiwdjbg394j011v-clang-19.1.7-lib/lib
  -L/nix/store/89dycbirpb9j8ckz74xwa0r2b4n82d0x-libcxx-19.1.7/lib
clang: error: no such file or directory: '$343201202.c'
clang: error: no input files
```

### Additional context

Rust compiler calls `cc` as linker, always with `LC_ALL=C`. Therefore `cargo build` always fail on linking if the project root path contains non-ascii characters.

### System metadata

macOS:
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.5.0, macOS 15.5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/a4wf74piifb6cpmkyisrzjcac62dvf9q-source`

Linux:

 - system: `"aarch64-linux"`
 - host os: `Linux 6.1.0-37-cloud-arm64, Debian GNU/Linux, 12 (bookworm), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.29.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/dlnlry1366ngn5b4rbix18b763arzqly-nixpkgs/nixpkgs`


### Notify maintainers

@dtzWill @Ericson2314 @lovek323 @alyssais @RossComputerGuy @rrbutani @sternenseemann @dtzWill @Ericson2314 @lovek323 @alyssais @RossComputerGuy @rrbutani @sternenseemann

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/419771
