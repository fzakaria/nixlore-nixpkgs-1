From: "gmacon" <gmacon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bap: Error loading z3ml on darwin
Date: Fri, 08 Dec 2023 17:16:22 +0000
Message-ID: <272953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272953
X-GitHub-Login: gmacon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The `bap` tool is failing to load `libz3.dylib` because it doesn't exist.

### Steps To Reproduce
Steps to reproduce the behavior:

On a darwin machine:
```
nix build github:NixOS/nixpkgs/ec750fd01963ab6b20ee1f0cb488754e8036d89d#ocamlPackages.bap
./result/bin/bap .
echo $?
```
(That's the commit of nixpkgs that's pinned in my project's flake.lock, but git says there were no changes to the bap derivation between that commit and `master`.)

### Expected behavior

bap prints nothing and exits successfully

### Screenshots
Here's what happens for me:
```console
$ nix build github:NixOS/nixpkgs/ec750fd01963ab6b20ee1f0cb488754e8036d89d#ocamlPackages.bap
$ ./result/bin/bap .
Failed to load plugin "primus-symbolic-executor": Failed to load z3ml: error loading shared library: Dynlink.Error (Dynlink.Cannot_open_dll "Failure(\"dlopen(/var/folders/m9/hhy3f7td5y7_0try7slr3czr001dz5/T/z3ml953701.cmxs, 0x000A): Library not loaded: '/nix/store/h2p3jkzblpb2sqdxgd11yww7dldgb243-z3-4.8.17-ocaml/lib/ocaml/4.14.1/site-lib/stublibs/libz3.dylib'\\n  Referenced from: '/private/var/folders/m9/hhy3f7td5y7_0try7slr3czr001dz5/T/z3ml953701.cmxs'\\n  Reason: tried: '/nix/store/h2p3jkzblpb2sqdxgd11yww7dldgb243-z3-4.8.17-ocaml/lib/ocaml/4.14.1/site-lib/stublibs/libz3.dylib' (no such file), '/usr/local/lib/libz3.dylib' (no such file), '/usr/lib/libz3.dylib' (no such file)\")")
Failed to load 1 plugins, details follow:
The plugin `/nix/store/l6sjrwiqkx6sjw23hjz6dpa6kx1j8in6-ocaml4.14.1-bap-2.5.0/lib/bap/primus_symbolic_executor.plugin' has failed with the following error:
Failed to load z3ml: error loading shared library: Dynlink.Error (Dynlink.Cannot_open_dll "Failure(\"dlopen(/var/folders/m9/hhy3f7td5y7_0try7slr3czr001dz5/T/z3ml953701.cmxs, 0x000A): Library not loaded: '/nix/store/h2p3jkzblpb2sqdxgd11yww7dldgb243-z3-4.8.17-ocaml/lib/ocaml/4.14.1/site-lib/stublibs/libz3.dylib'\\n  Referenced from: '/private/var/folders/m9/hhy3f7td5y7_0try7slr3czr001dz5/T/z3ml953701.cmxs'\\n  Reason: tried: '/nix/store/h2p3jkzblpb2sqdxgd11yww7dldgb243-z3-4.8.17-ocaml/lib/ocaml/4.14.1/site-lib/stublibs/libz3.dylib' (no such file), '/usr/local/lib/libz3.dylib' (no such file), '/usr/lib/libz3.dylib' (no such file)\")")

$ echo $?
1
```
### Additional context
```console
$ ls -l /nix/store/h2p3jkzblpb2sqdxgd11yww7dldgb243-z3-4.8.17-ocaml/lib/ocaml/4.14.1/site-lib/stublibs
.r-xr-xr-x 426k root 31 Dec  1969 dllz3ml.so
.r--r--r--    3 root 31 Dec  1969 dllz3ml.so.owner
```
I think the presence of the `.so` file there is suspicious.

I tried overriding the derivation to add the `fixDarwinDylibNames` hook, but that didn't fix the problem.

I also mentioned this problem [on Matrix](https://matrix.to/#/!lheuhImcToQZYTQTuI:nixos.org/$VGgoUNxpuBj2IzOqn6prZGjvJrafIc_IOUCiusjdTiw?via=nixos.org&via=matrix.org&via=nixos.dev) but didn't get any responses there.

### Notify maintainers

@maurer

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.1`
 - channels(gmacon3): `"nixpkgs-22.11-darwin"`
 - channels(root): `"nixpkgs-23.05-darwin"`
 - nixpkgs: `/Users/gmacon3/.nix-defexpr/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/272953
