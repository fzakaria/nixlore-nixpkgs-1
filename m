From: "mobotsar" <mobotsar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python313Packages.pygments: Fails to build with `attempt to call something which is not a function`
Date: Mon, 16 Jun 2025 17:29:26 +0000
Message-ID: <417286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417286
X-GitHub-Login: mobotsar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

I get a long error message when running `nix-shell -p python313Package.pygments` about some syntax/type error, and the nix-shell repl does not start. The message is attached.

### Steps to reproduce

1. Install single-user nix on Fedora 42 KDE (amd64).
2. Run `nix-shell -p python313Package.pygments`

That's all.

### Expected behaviour

There should be no error; pygmentize, etc should be available in the nix shell repl.

### Screenshots

_No response_

### Relevant log output
```console
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'shell'
         whose name attribute is located at /nix/store/wq96zgbaapasxnzbg79blpkl0vl5mpz8-nixpkgs/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:461:13

       … while evaluating attribute 'buildInputs' of derivation 'shell'
         at /nix/store/wq96zgbaapasxnzbg79blpkl0vl5mpz8-nixpkgs/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:516:13:
          515|             depsHostHost = elemAt (elemAt dependencies 1) 0;
          516|             buildInputs = elemAt (elemAt dependencies 1) 1;
             |             ^
          517|             depsTargetTarget = elemAt (elemAt dependencies 2) 0;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attempt to call something which is not a function but a set: { type = "derivation"; CPPFLAGS = "-I/nix/store/6xdqw12jqln2zsbylw1jvcyazblfsrx4-bzip2-1.0.8-dev/include -I/nix/store/bmr6h8wmrji5mvy3rk8lkfapj8n25i1j-expat-2.7.1-dev/include -I/nix/store/93q4s105xxhzxf67r1wdd9vwwfi16rbb-libffi-3.4.8-dev/include -I/nix/store/fnzbi6b8q79faggzj53paqi7igr091w0-util-linux-minimal-2.41-dev/include -I/nix/store/qizipyz9y17nr4w4gmxvwd3x4k0bp2rh-libxcrypt-4.4.38/include -I/nix/store/2ihsw8s90hasyp69rc06wsn2svwnwk58-mpdecimal-4.0.0-dev/include -I/nix/store/myw381bc9yqd709hpray9lp7l98qmlm1-ncurses-6.5-dev/include -I/nix/store/kcgqglb4iax0zh5jlrxmjdik93wlgsrq-openssl-3.4.1-dev/include -I/nix/store/92gwa4j45skp8d096csmnj2a8jcn0q9w-sqlite-3.48.0-dev/include -I/nix/store/3z23sbqb38n97gx51w0668dbpd1xl6z8-xz-5.8.1-dev/include -I/nix/store/cbdvjyn19y77m8l06n089x30v7irqz3j-zlib-1.3.1-dev/include -I/nix/store/lwh5d2f7fmjg7hgrppwbn78w2aigmv08-tzdata-2025b-dev/include -I/nix/store/a1gw43id5m6rm527xz36kmi71axx20hq-gdbm-1.25-dev/include -I/nix/store/4sq2x2770k0xrjshdi6piqrazqjfi5s4-readline-8.2p13-dev/include"; LDFLAGS = "-L/nix/store/zrnqzhcvlpiycqbswl0w172y4bpn0lb4-bzip2-1.0.8/lib -L/nix/store/j0bzxly2rvcym1zkhn393adiqcwn8np6-expat-2.7.1/lib -L/nix/store/90c412b9wqhfny300rg5s2gpsbrqb31q-libffi-3.4.8/lib -L/nix/store/r03ly1w54924k8fag1dhjl3yrllj6czd-util-linux-minimal-2.41-lib/lib -L/nix/store/qizipyz9y17nr4w4gmxvwd3x4k0bp2rh-libxcrypt-4.4.38/lib -L/nix/store/wyf93cvh25b2xg82mkjcpmwgcspk0ggr-mpdecimal-4.0.0/lib -L/nix/store/vfmnmqsnfiiqmphy7ffh2zqynsxfck1q-ncurses-6.5/lib -L/nix/store/8pviily4fgsl02ijm65binz236717wfs-openssl-3.4.1/lib -L/nix/store/yfjzkkkyxcalyj7l1n4d4y6s81i65hmy-sqlite-3.48.0/lib -L/nix/store/pa60s415p92gnhv5ffz1bmfgzzfvhvd8-xz-5.8.1/lib -L/nix/store/srby6wmvg7dp454pwb6qvaxdiri38sc1-zlib-1.3.1/lib -L/nix/store/qyihkwbhd70ynz380whj3bsxk1d2lyc4-tzdata-2025b/lib -L/nix/store/qkzkz12l4q06lzbji0ifgynzrd44bpjs-gdbm-1.25-lib/lib -L/nix/store/971mpk4nqhqcxggx0yi60w9y1ya570bj-readline-8.2p13/lib"; LIBS = "-lcrypt"; NIX_LDFLAGS = "-lgcc_s"; PYTHONHASHSEED = 0; __ignoreNulls = true; __structuredAttrs = false; all = «thunk»; args = [ "-e" /nix/store/wq96zgbaapasxnzbg79blpkl0vl5mpz8-nixpkgs/nixpkgs/pkgs/stdenv/generic/source-stdenv.sh /nix/store/wq96zgbaapasxnzbg79blpkl0vl5mpz8-nixpkgs/nixpkgs/pkgs/stdenv/generic/default-builder.sh ]; «82 attributes elided» }
       at «string»:1:147:
            1| {...}@args: with import <nixpkgs> args; (pkgs.runCommandCC or pkgs.runCommand) "shell" { buildInputs = [ (soupault) (woff2) (harfbuzz) (jotdown) (python3.12-pygments) ]; } ""
             |
```
### Additional context

_No response_

### System metadata

this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/7d0871d6pn8r51sbpclclg56mmrq761a-nix-info
copying path '/nix/store/7d0871d6pn8r51sbpclclg56mmrq761a-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.9-300.fc42.x86_64, Fedora Linux, 42 (KDE Plasma Desktop Edition), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.29.0`
 - nixpkgs: `/nix/store/wq96zgbaapasxnzbg79blpkl0vl5mpz8-nixpkgs/nixpkgs`

### Notify maintainers

@Sigmanificient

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
GitHub: https://github.com/NixOS/nixpkgs/issues/417286
