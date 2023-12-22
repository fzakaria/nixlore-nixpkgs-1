From: "selfuryon" <selfuryon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nim: update nim1 v1.6.14 -> v1.6.18 and nim2 v2.0.0 -> v2.0.2
Date: Fri, 22 Dec 2023 23:29:44 +0000
Message-ID: <276161.c1868128708@nixpkgs.nixlore.dev>
In-Reply-To: <276161@nixpkgs.nixlore.dev>
References: <276161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276161#issuecomment-1868128708
X-GitHub-Login: selfuryon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The output of `nix run nixpkgs#nixpkgs-review -- pr 276161`

The output
```console
$ nix run nixpkgs#nixpkgs-review -- pr 276161
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/276161/head:refs/nixpkgs-review/1
remote: Enumerating objects: 220, done.
remote: Counting objects: 100% (36/36), done.
remote: Compressing objects: 100% (4/4), done.
remote: Total 220 (delta 32), reused 32 (delta 32), pack-reused 184
Receiving objects: 100% (220/220), 52.83 KiB | 389.00 KiB/s, done.
Resolving deltas: 100% (99/99), completed with 17 local objects.
From https://github.com/NixOS/nixpkgs
   8744e94ad723..f23b7cac2866  master                -> refs/nixpkgs-review/0
 * [new ref]                   refs/pull/276161/head -> refs/nixpkgs-review/1
$ git worktree add /home/syakovlev/.cache/nixpkgs-review/pr-276161/nixpkgs f23b7cac2866658c6c0ab50ba61fd57e4fea0229
Preparing worktree (detached HEAD f23b7cac2866)
Updating files: 100% (38655/38655), done.
HEAD is now at f23b7cac2866 Merge pull request #274980 from Madouura/pr/rocm_5
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/syakovlev/.cache/nixpkgs-review/pr-276161/nixpkgs nixpkgs-overlays=/tmp/tmp3kvdwsas -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git merge --no-commit --no-ff 8efc18da1b309d015933e7966f2f98742a82098b
Automatic merge went well; stopped before committing as requested
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/syakovlev/.cache/nixpkgs-review/pr-276161/nixpkgs nixpkgs-overlays=/tmp/tmp3kvdwsas -qaP --xml --out-path --s27 packages updated:-import-from-derivation --meta
atlas-unstable base45 c2nim emocli eris hottext mosdepth nim-unwrapped-1 (1.6.14 → 1.6.18) nim-unwrapped-2 (2.0.0 → 2.0.2) nimble nimdow nimlsp nimmm nim_builder (2.0.0 → 2.0.2) nim_lk nitch nitter-unstable nrpl promexplorer snekim swaycwd syndicate_utils tridactyl-native ttop vimplugin-fruzzy nim1 (1.6.14 → 1.6.18) nim (2.0.0 → 2.0.2)

$ nix build --nix-path nixpkgs=/home/syakovlev/.cache/nixpkgs-review/pr-276161/nixpkgs nixpkgs-overlays=/tmp/tmp3kvdwsas --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed -f /home/syakovlev/.cache/nixpkgs-review/pr-276161/build.nix
error: builder for '/nix/store/prpbqm7qyrn7cbjyf4n1qgsl5d6w95cb-vimplugin-fruzzy-2020-08-31.drv' failed with exit code 2;
       last 10 log lines:
       > cd rplugin/python3 && \
       >   nim c --nimcache:/build --path:/nix/store/yy74hg6i153fhclkm6cqjdn4656yhf6v-source --path:/nix/store/ih425sblhx035czn05934nk7nzfn2gp7-source --app:lib --out:fruzzy_mod.so -d:release -d:removelogger fruzzy_mod
       > Hint: used config file '/nix/store/4wjkg1b4pfclp85c1pyw4vr6ivkvg1pz-x86_64-unknown-linux-gnu-nim-wrapper-2.0.2/etc/nim/nim.cfg' [Conf]
       > Hint: used config file '/nix/store/4wjkg1b4pfclp85c1pyw4vr6ivkvg1pz-x86_64-unknown-linux-gnu-nim-wrapper-2.0.2/etc/nim/config.nims' [Conf]
       > Hint: used config file '/build/source/nim.cfg' [Conf]
       > ...................................................................................................................................
       > /nix/store/yy74hg6i153fhclkm6cqjdn4656yhf6v-source/nimpy.nim(223, 37) Error: type mismatch: got <string, PPyObject, typeof(nil)>
       > but expected one of:
       > proc (name: cstring, base: PPyObject, dict: PPyObject): PPyObject{.cdecl.}
       > make: *** [Makefile:26: build] Error 1
       For full logs, run 'nix log /nix/store/prpbqm7qyrn7cbjyf4n1qgsl5d6w95cb-vimplugin-fruzzy-2020-08-31.drv'.
error: 1 dependencies of derivation '/nix/store/vgimq8y3174s7ihbhg67bparqys8yw3n-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/276161

1 package failed to build:
vimPlugins.fruzzy

27 packages built:
base45 c2nim emocli eriscmd eriscmd.bin hottext mosdepth nim nim-atlas nim-unwrapped-1 nim-unwrapped-2 nim1 nim_builder nim_lk nimble nimdow nimlsp nimmm nitch nitter nrpl promexplorer snekim swaycwd syndicate_utils tridactyl-native ttop

$ /nix/store/p1l4j192w1abk7mmkg60qmvc18svhky4-nix-2.18.1/bin/nix-shell /home/syakovlev/.cache/nixpkgs-review/pr-276161/shell.nix --nix-path nixpkgs=/home/syakovlev/.cache/nixpkgs-review/pr-276161/nixpkgs nixpkgs-overlays=/tmp/tmp3kvdwsas
```
Looks like we have problem only with `vimPlugin.fruzzy`, which has the last commit 3 years old. What should we do with that?
