From: "secufoe" <secufoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] botan: fix static build
Date: Thu, 08 May 2025 15:03:42 +0000
Message-ID: <405270.c2863387242@nixpkgs.nixlore.dev>
In-Reply-To: <405270@nixpkgs.nixlore.dev>
References: <405270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405270#issuecomment-2863387242
X-GitHub-Login: secufoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"
fetching path input 'path:/nix/store/kcmmd6alr3lx56vkf72503h3pxgf6iv4-source'
these 2 paths will be fetched (0.13 MiB download, 0.69 MiB unpacked):
  /nix/store/m2lxaq60nj1rjjpnnab9skxv58ww9f83-nixpkgs-review-3.2.0
  /nix/store/dvvd5879qis48rclfrlz58s52q6mbsji-python3.12-argcomplete-3.5.3
copying path '/nix/store/dvvd5879qis48rclfrlz58s52q6mbsji-python3.12-argcomplete-3.5.3' from 'https://cache.nixos.org'...
copying path '/nix/store/m2lxaq60nj1rjjpnnab9skxv58ww9f83-nixpkgs-review-3.2.0' from 'https://cache.nixos.org'...
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
From https://github.com/NixOS/nixpkgs
   3f007172c94b..2ba0dcad2e10  master     -> refs/nixpkgs-review/0
$ git worktree add /home/nfoerster/.cache/nixpkgs-review/rev-c5169e932d8c88b8adec7fcb0706f8638f31d9ca/nixpkgs 2ba0dcad2e10bd821f639b2de38db094a33a6399
Preparing worktree (detached HEAD 2ba0dcad2e10)
Updating files: 100% (47763/47763), done.
HEAD is now at 2ba0dcad2e10 gitbutler: 0.14.18 -> 0.14.19 (#402724)
Local evaluation for computing rebuilds
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/nfoerster/.cache/nixpkgs-review/rev-c5169e932d8c88b8adec7fcb0706f8638f31d9ca/nixpkgs nixpkgs-overlays=/tmp/tmpx63ppl8g -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git merge --no-commit --no-ff c5169e932d8c88b8adec7fcb0706f8638f31d9ca
Automatic merge went well; stopped before committing as requested
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/nfoerster/.cache/nixpkgs-review/rev-c5169e932d8c88b8adec7fcb0706f8638f31d9ca/nixpkgs nixpkgs-overlays=/tmp/tmpx63ppl8g -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
--------- Impacted packages on 'x86_64-linux' ---------
23 packages updated:
biboumi botan botan chicken-botan corectrl emilua-botan esphome esptool ikiwiki keepassxc monotone python3.12-lxmf python3.12-nomadnet python3.12-rns python3.13-lxmf python3.13-nomadnet python3.13-rns qownnotes rehex rnp rns softhsm step-kms-plugin


$ nix build --file /nix/store/m2lxaq60nj1rjjpnnab9skxv58ww9f83-nixpkgs-review-3.2.0/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/home/nfoerster/.cache/nixpkgs-review/rev-c5169e932d8c88b8adec7fcb0706f8638f31d9ca/nixpkgs nixpkgs-overlays=/tmp/tmpx63ppl8g' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr local-system x86_64-linux --argstr nixpkgs-path /home/nfoerster/.cache/nixpkgs-review/rev-c5169e932d8c88b8adec7fcb0706f8638f31d9ca/nixpkgs --argstr nixpkgs-config-path /tmp/tmp7f_1hrad.nix --argstr attrs-path /home/nfoerster/.cache/nixpkgs-review/rev-c5169e932d8c88b8adec7fcb0706f8638f31d9ca/attrs.nix
--------- Report for 'x86_64-linux' ---------
40 packages built:
biboumi botan2 botan2.bin botan2.dev botan2.doc botan2.man botan3 botan3.bin botan3.dev botan3.doc botan3.man chickenPackages_5.chickenEggs.botan corectrl emiluaPlugins.botan esphome esphome.dist esptool esptool.dist ikiwiki-full keepassxc monotone python312Packages.lxmf python312Packages.lxmf.dist python312Packages.nomadnet python312Packages.nomadnet.dist rns rns.dist python313Packages.lxmf python313Packages.lxmf.dist python313Packages.nomadnet python313Packages.nomadnet.dist python313Packages.rns python313Packages.rns.dist qownnotes rehex rnp rnp.dev rnp.lib softhsm step-kms-plugin


$ /nix/store/cl4kjmn7vax9vbi53adxzb9ndwrjk5q6-nix-2.28.1/bin/nix-shell --argstr local-system x86_64-linux --argstr nixpkgs-path /home/nfoerster/.cache/nixpkgs-review/rev-c5169e932d8c88b8adec7fcb0706f8638f31d9ca/nixpkgs --argstr nixpkgs-config-path /tmp/tmp7f_1hrad.nix --argstr attrs-path /home/nfoerster/.cache/nixpkgs-review/rev-c5169e932d8c88b8adec7fcb0706f8638f31d9ca/attrs.nix --nix-path 'nixpkgs=/home/nfoerster/.cache/nixpkgs-review/rev-c5169e932d8c88b8adec7fcb0706f8638f31d9ca/nixpkgs nixpkgs-overlays=/tmp/tmpx63ppl8g' /nix/store/m2lxaq60nj1rjjpnnab9skxv58ww9f83-nixpkgs-review-3.2.0/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix
```
