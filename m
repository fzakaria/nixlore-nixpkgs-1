From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `octave.withPackages(ps: [ps.netcdf])` fails to build
Date: Fri, 19 Jul 2024 09:52:52 +0000
Message-ID: <328389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328389
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
Incompatible version or missing dependency?
libnetcdf.so.19: cannot open shared object file: No such file or directory
error: called from
    doc_cache_create>create_cache at line 116 column 20
    gen_doc_cache_in_dir>@<anonymous> at line 150 column 20
    doc_cache_create>gen_doc_cache_in_dir at line 151 column 9
    doc_cache_create at line 62 column 12
    install>generate_lookfor_cache at line 840 column 5
    install at line 241 column 7
    pkg at line 619 column 9
error: ignoring const execution_exception& while preparing to exit
error: builder for '/nix/store/q7k02idgraflghp4nmnil14skh6ivcr9-octave-8.3.0-env.drv' failed with exit code 1;
```
### Steps To Reproduce
```
nix shell --impure \
  --expr '
    with builtins.getFlake "nixpkgs";
    with legacyPackages.${builtins.currentSystem};
    octave.withPackages(ps: [
      ps.netcdf
    ])
  ' --command octave
```
### Expected behavior

No error.

### Additional context

https://github.com/NixOS/nixpkgs/pull/260574 & https://github.com/NixOS/nixpkgs/pull/328318 .

Perhaps we should add some kind of `installCheckPhase` to all `octavePackages` that will test whether octave can actually build them - this way we'd be aware of such failures as early as possible.

### Notify maintainers

@KarlJoad @7c6f434c

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/328389
