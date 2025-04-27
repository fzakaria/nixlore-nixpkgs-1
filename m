From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnudatalanguage: 1.0.1 -> 1.1.1
Date: Sun, 27 Apr 2025 17:42:52 +0000
Message-ID: <402069.r2797702851@nixpkgs.nixlore.dev>
In-Reply-To: <402069@nixpkgs.nixlore.dev>
References: <402069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402069#pullrequestreview-2797702851
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Hash checked. `nix-prefetch-github` shows a different hash, but that's probably due to #8567, as using the hash returned by `nix-prefetch-github` causes hash mismatch when building `gnudatalanguage.src`. The hash-mismatch message also proves that the hash in the PR diff is correct.

```console
❯ nix-prefetch-github --rev refs/tags/v1.1.1 --fetch-submodules --leave-dot-git gnudatalanguage gdl
WARNING: --leave-dot-git was used. The resulting fetchFromGitHub directive might be non deterministic. Check https://github.com/NixOS/nixpkgs/issues/8567 for more information
{
    "owner": "gnudatalanguage",
    "repo": "gdl",
    "rev": "0ae39392bb1dd4da411189c4caadf9fd93460273",
    "hash": "sha256-gzhVGfahDLQRrvsG4bDjDJnLGJ8vGxdY35CAGwytHSU=",
    "fetchSubmodules": true,
    "leaveDotGit": true
}
```

```console
❯ nix build --no-link --print-out-paths -L -f . gnudatalanguage
/nix/store/f7n491b8llcp08kz3s34xdws2h1zhfnx-gnudatalanguage-1.1.1

nixpkgs_factor-lang on  HEAD (2576483) [$] took 13s 
❯ nix build --no-link --print-out-paths -L -f . gnudatalanguage
source> exporting https://github.com/gnudatalanguage/gdl.git (rev refs/tags/v1.1.1) into /nix/store/1mdw9n8is7hy1kf6rbp88ig3hwqhvyw3-source
source> Initialized empty Git repository in /nix/store/1mdw9n8is7hy1kf6rbp88ig3hwqhvyw3-source/.git/
source> remote: Enumerating objects: 1518, done.
source> remote: Counting objects: 100% (1518/1518), done.
source> remote: Compressing objects: 100% (1379/1379), done.
source> remote: Total 1518 (delta 194), reused 939 (delta 124), pack-reused 0 (from 0)
source> Receiving objects: 100% (1518/1518), 32.42 MiB | 3.69 MiB/s, done.
source> Resolving deltas: 100% (194/194), done.
source> From https://github.com/gnudatalanguage/gdl
source>  * tag               v1.1.1     -> FETCH_HEAD
source> Switched to a new branch 'fetchgit'
source> Submodule 'src/whereami' (https://github.com/gpakosz/whereami) registered for path 'src/whereami'
source> Cloning into '/nix/store/1mdw9n8is7hy1kf6rbp88ig3hwqhvyw3-source/src/whereami'...
source> remote: Enumerating objects: 37, done.
source> remote: Counting objects: 100% (37/37), done.
source> remote: Compressing objects: 100% (29/29), done.
source> remote: Total 37 (delta 4), reused 26 (delta 3), pack-reused 0 (from 0)
source> Receiving objects: 100% (37/37), 19.44 KiB | 272.00 KiB/s, done.
source> Resolving deltas: 100% (4/4), done.
source> remote: Enumerating objects: 215, done.
source> remote: Counting objects: 100% (215/215), done.
source> remote: Compressing objects: 100% (98/98), done.
source> remote: Total 199 (delta 104), reused 184 (delta 89), pack-reused 0 (from 0)
source> Receiving objects: 100% (199/199), 31.87 KiB | 487.00 KiB/s, done.
source> Resolving deltas: 100% (104/104), completed with 11 local objects.
source> From https://github.com/gpakosz/whereami
source>  * branch            ba364cd54fd431c76c045393b6522b4bff547f50 -> FETCH_HEAD
source> Submodule path 'src/whereami': checked out 'ba364cd54fd431c76c045393b6522b4bff547f50'
source> Enumerating objects: 1518, done.
source> Counting objects: 100% (1518/1518), done.
source> Compressing objects: 100% (1503/1503), done.
source> Writing objects: 100% (1518/1518), done.
source> Total 1518 (delta 186), reused 1298 (delta 0), pack-reused 0 (from 0)
source> Enumerating objects: 1518, done.
source> Nothing new to pack.
source> Deleted remote-tracking branch origin/master (was dcb52a0).
source> Enumerating objects: 236, done.
source> Counting objects: 100% (236/236), done.
source> Compressing objects: 100% (219/219), done.
source> Writing objects: 100% (236/236), done.
source> Total 236 (delta 112), reused 122 (delta 0), pack-reused 0 (from 0)
source> Enumerating objects: 236, done.
source> Nothing new to pack.
error: hash mismatch in fixed-output derivation '/nix/store/clxaq3y3sq30jgsfcr1r1hds3phmpsbl-source.drv':
         specified: sha256-gzhVGfahDLQRrvsG4bDjDJnLGJ8vGxdY35CAGwytHSU=
            got:    sha256-zeqxW5DDCiRRU3mNlTUwBegHqX53pRGSm+RAN/0pBD8=
error: 1 dependencies of derivation '/nix/store/0a19gxy1022jh9xzzq2zyj35ijrky4k1-gnudatalanguage-1.1.1.drv' failed to build
```

Functionality tested with `PLOT, [0, 1], [1, 0]` from the GDL interactive prompt.

```console
  GDL - GNU Data Language, Version 0ae3939-dirty
- For basic information type HELP,/INFO
- Default library routine search path used (GDL_PATH/IDL_PATH env. var. not set): /nix/store/f7n491b8llcp08kz3s34xdws2h1zhfnx-gnudatalanguage-1.1.1/bin/../share/gnudatalanguage/lib
- Using WxWidgets as graphics library (windows and widgets).
- No startup file read (GDL_STARTUP/IDL_STARTUP env. var. not set). 
- Please report bugs, feature or help requests and patches at: https://github.com/gnudatalanguage/gdl

GDL> PLOT, [0, 1], [1, 0]
GDL> 
```

![Screenshot of the pop-up window containing the plot of a line segment from point (1, 0) to point (0, 1)](https://github.com/user-attachments/assets/74dde84a-0385-447a-aeb9-fc16e0d8332a)

Reviewed-by: ShamrockLee <ShamrockLee@users.noreply.github.com>
