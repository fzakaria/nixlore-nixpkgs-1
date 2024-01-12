From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: slurm: doesn't build libpmi.so
Date: Fri, 12 Jan 2024 03:12:05 +0000
Message-ID: <280406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280406
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Mpich mentions that their `--with-pm=slurm` requires a certain `libpmi.so` from `slurm` and recommends using it over `libpmi.so` from `pmix`:
- https://github.com/pmodels/mpich/blob/5d478d9a76d970ad198ea3f2126c5b13e36f57e1/doc/wiki/faq/Frequently_Asked_Questions.md?plain=1#L563-L565
- https://github.com/pmodels/mpich/blob/5d478d9a76d970ad198ea3f2126c5b13e36f57e1/configure.ac#L1665-L1667
- https://github.com/pmodels/mpich/blob/5d478d9a76d970ad198ea3f2126c5b13e36f57e1/doc/wiki/source_code/Cray.md?plain=1#L24

The slurm repo does mention the library:
- https://github.com/SchedMD/slurm/blob/54d6f36e433fd16bf635bd366a32e8621fd5330d/slurm.spec#L312-L319

Our `slurm` doesn't build one, including if one omits `pmix` from build inputs

### Steps to reproduce

```
❯ nix build .#slurm --print-out-paths
/nix/store/qbrs5n8848r1a5b61v31fbj3wpraz5c8-slurm-23.11.1.1
❯ fd .so'$' result -x readelf -d | rg libpmi
```



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/280406
