From: "nrakochy" <nrakochy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nginx
Date: Fri, 11 Oct 2024 15:44:51 +0000
Message-ID: <347946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347946
X-GitHub-Login: nrakochy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

`nix build -I nixpkgs=flake:github:NixOS/nixpkgs/24.05 nixpkgs#nginx`

### Build log
```
building '/nix/store/lzkwyka929nqvb7jq6gmsa67cax9xwlh-perl-5.38.2.drv'...
error: builder for '/nix/store/lzkwyka929nqvb7jq6gmsa67cax9xwlh-perl-5.38.2.drv' failed with exit code 2;
       last 10 log lines:
       > cc -c -DPERL_CORE -fno-common -DPERL_DARWIN -mmacosx-version-min=11.0 -DNO_POSIX_2008_LOCALE -fno-strict-aliasing -pipe -fstack-protector-strong -I/nix/store/ai5w4kd950rdj7djm4yn565
9rkbcn5h7-libSystem-11.0.0/include -std=c99 -O3 -Wall -Werror=pointer-arith -Werror=vla -Wextra -Wno-long-long -Wno-declaration-after-statement -Wc++-compat -Wwrite-strings time64.c
       > cc -c -DPERL_CORE -fno-common -DPERL_DARWIN -mmacosx-version-min=11.0 -DNO_POSIX_2008_LOCALE -fno-strict-aliasing -pipe -fstack-protector-strong -I/nix/store/ai5w4kd950rdj7djm4yn565
9rkbcn5h7-libSystem-11.0.0/include -std=c99 -O3 -Wall -Werror=pointer-arith -Werror=vla -Wextra -Wno-long-long -Wno-declaration-after-statement -Wc++-compat -Wwrite-strings miniperlmain.c
       > cc -mmacosx-version-min=11.0 -fstack-protector-strong -L/nix/store/ai5w4kd950rdj7djm4yn5659rkbcn5h7-libSystem-11.0.0/lib -force_flat_namespace -o miniperl \
       >     opmini.o perlmini.o universalmini.o  gv.o toke.o perly.o pad.o regcomp.o regcomp_debug.o regcomp_invlist.o regcomp_study.o regcomp_trie.o regexec.o dump.o util.o mg.o reentr.o m
ro_core.o keywords.o builtin.o class.o hv.o av.o run.o pp_hot.o sv.o pp.o scope.o pp_ctl.o pp_sys.o peep.o doop.o doio.o utf8.o taint.o deb.o globals.o perlio.o numeric.o mathoms.o locale.o
pp_pack.o pp_sort.o caretx.o dquote.o time64.o  miniperlmain.o
       > DYLD_LIBRARY_PATH=/private/tmp/nix-build-perl-5.38.2.drv-2/perl-5.38.2 ./miniperl -w -Ilib -Idist/Exporter/lib -MExporter -e '<?>' || sh -c 'echo >&2 Failed to build miniperl.  Plea
se run make minitest; exit 1'
       > DYLD_LIBRARY_PATH=/private/tmp/nix-build-perl-5.38.2.drv-2/perl-5.38.2 ./miniperl -Ilib -f write_buildcustomize.pl
       > rm -f pod/perl5382delta.pod
       > /nix/store/n0z3xb9d90qqm8qp13r271x6a9r109gi-bootstrap-stage0-clang/bin/ln -s perldelta.pod pod/perl5382delta.pod
       > DYLD_LIBRARY_PATH=/private/tmp/nix-build-perl-5.38.2.drv-2/perl-5.38.2 ./miniperl -Ilib autodoc.pl
       > make: *** [GNUmakefile:442: pod/perlintern.pod] Killed: 9
```
### Additional context

This appears to be the same issue reported in #295608, which is a Perl bug in 5.38.2 fixed in nixpkgs `staging`. I also tried
```nix
     nginx-override = pkgs.nginx.overrideAttrs (_final: _prev: {
              withPerl = false;
    });

```
which I would have expected to work.  Since `perl` is defined [as a buildInput](https://github.com/NixOS/nixpkgs/blob/nixos-24.05/pkgs/servers/http/nginx/generic.nix#L67), perhaps it does not honor the flag for this particular build error. Could this `perl` dependency be made optional?

It might just work™️  to bump the perl dependency 🤷

### Notify maintainers

Thanks for taking a look, pinging based on commit history 🙏

@RaitoBezarius @Izorkin

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.6.0, macOS 14.7`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.1`
 - 
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/347946
