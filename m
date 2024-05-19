From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Imhex run failure.
Date: Sun, 19 May 2024 17:41:12 +0000
Message-ID: <309532.c2119310451@nixpkgs.nixlore.dev>
In-Reply-To: <309532@nixpkgs.nixlore.dev>
References: <309532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309532#issuecomment-2119310451
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First bad commit: ed36fa3563b27fa801dbca07f55c428cb06d0f0c
```
ed36fa3563b27fa801dbca07f55c428cb06d0f0c is the first bad commit
commit ed36fa3563b27fa801dbca07f55c428cb06d0f0c
Merge: b93b4e9b5279 d9f0c7947673
Author: Sandro <sandro.jaeckel@gmail.com>
Date:   Sun Apr 21 19:49:30 2024 +0200

    Merge pull request #293296 from getchoo/pkgs/glfw/3.4
    
    glfw: 3.3.10 -> 3.4

 pkgs/development/libraries/glfw/3.x.nix | 31 +++++++++++++++++++------------
 pkgs/top-level/aliases.nix              |  2 ++
 pkgs/top-level/all-packages.nix         |  5 -----
 3 files changed, 21 insertions(+), 17 deletions(-)
```
  git bisect log
```
git bisect start '--first-parent'
# status: waiting for both good and bad commits
# bad: [356dc711b17bc5bf69a9e9741b5a4e20d049e573] Merge pull request #311940 from NixOS/haskell-updates
git bisect bad 356dc711b17bc5bf69a9e9741b5a4e20d049e573
# status: waiting for good commit(s), bad commit known
# good: [d242920707fa99e5f3de8369a49a475ede22c7d3] imhex: 1.32.2 -> 1.33.2
git bisect good d242920707fa99e5f3de8369a49a475ede22c7d3
# bad: [a7058356069e7b5d362f9130c620d3b8b5ceb543] Merge pull request #307422 from fabaff/aiovodafone-bump
git bisect bad a7058356069e7b5d362f9130c620d3b8b5ceb543
# good: [fab10c0888a3cc5ea1f4aa72c3e7bd46bc66b826] Merge pull request #244908 from TomaSajt/sourcery
git bisect good fab10c0888a3cc5ea1f4aa72c3e7bd46bc66b826
# bad: [123edd97fa0ab89a60129cc839e7df6b8cfdce86] Merge pull request #305118 from superherointj/godot-4.2.2-stable
git bisect bad 123edd97fa0ab89a60129cc839e7df6b8cfdce86
# good: [5fd470c88f4d338202b79e8da774d5cb3b994702] Merge pull request #305399 from LeSuisse/acpica-tools-20240322
git bisect good 5fd470c88f4d338202b79e8da774d5cb3b994702
# good: [25a77d37f32347875a5079d9f1beb192f0a5e93b] lib2geom: remove overrideLibcxx
git bisect good 25a77d37f32347875a5079d9f1beb192f0a5e93b
# bad: [6a4604660da510e157eb861564dc3ad488d88d34] Merge pull request #305904 from r-ryantm/auto-update/reviewdog
git bisect bad 6a4604660da510e157eb861564dc3ad488d88d34
# bad: [3897ab680597325c7daf7bfddd2bc65591f284fd] Merge pull request #305854 from txgk/newGumboLink
git bisect bad 3897ab680597325c7daf7bfddd2bc65591f284fd
# bad: [4ca10a41c20b4c4b92d319bbdeee7f12a4ea9c73] Merge pull request #305783 from nrabulinski/incus-client
git bisect bad 4ca10a41c20b4c4b92d319bbdeee7f12a4ea9c73
# bad: [19081514c247fbe95d0cd9094e530cafd43dbe7f] Merge pull request #304608 from tmuehlbacher/fix-fzf-bash-completions
git bisect bad 19081514c247fbe95d0cd9094e530cafd43dbe7f
# bad: [a3739c256323c3c0576fac505f5792dbab8435e0] Merge pull request #303224 from 0z13/oauth2_proxy-add-issuer-url
git bisect bad a3739c256323c3c0576fac505f5792dbab8435e0
# good: [4b102e1df4f975bc78bce96c8c5390cd331b4152] Merge pull request #305374 from r-ryantm/auto-update/intel-compute-runtime
git bisect good 4b102e1df4f975bc78bce96c8c5390cd331b4152
# bad: [ed36fa3563b27fa801dbca07f55c428cb06d0f0c] Merge pull request #293296 from getchoo/pkgs/glfw/3.4
git bisect bad ed36fa3563b27fa801dbca07f55c428cb06d0f0c
# good: [b93b4e9b527904aadf52dba6ca35efde2067cbd4] Merge pull request #305745 from r-ryantm/auto-update/open-scq30
git bisect good b93b4e9b527904aadf52dba6ca35efde2067cbd4
# first bad commit: [ed36fa3563b27fa801dbca07f55c428cb06d0f0c] Merge pull request #293296 from getchoo/pkgs/glfw/3.4
```
