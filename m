From: "thielema" <thielema@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: haskellPackages.llvm-tf
Date: Fri, 12 Jul 2024 20:26:24 +0000
Message-ID: <326648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326648
X-GitHub-Login: thielema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

In a flake I get this build error:
~~~~
       error: Package ‘llvm-tf-16.0’ in /nix/store/kr5gpvypsqk6h2ahjk7lj40293fyzjbx-source/pkgs/development/haskell-modules/hackage-packages.nix:194254 is marked as broken, refusing to evaluate.
~~~~

However, with `NIXPKGS_ALLOW_BROKEN=1` the package `llvm-tf` can be built. Maybe it is a failure in the tests? How can I find the build logs? I try searching in:

https://hydra.nixos.org/jobset/nixpkgs/haskell-updates#tabs-jobs

I can find some packages containing “llvm” in the name, but nothing matches “llvm-tf”. :-(

### Notify maintainers

@maralorn @sternenseemann 


### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.0-22-amd64, Debian GNU/Linux, 12 (bookworm), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/home/thielema/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/326648
