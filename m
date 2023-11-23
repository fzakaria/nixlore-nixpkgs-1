From: "sgrb" <sgrb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Disable global cache for emscripten
Date: Thu, 23 Nov 2023 17:52:33 +0000
Message-ID: <263625.c1824778954@nixpkgs.nixlore.dev>
In-Reply-To: <263625@nixpkgs.nixlore.dev>
References: <263625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263625#issuecomment-1824778954
X-GitHub-Login: sgrb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you run more tests than just ghcjs to see if we introduce regressions by doing that?

Checked with nixpkg-review, seems to be OK:

```
$ nix-shell -p nixpkgs-review --run "nixpkgs-review pr 263625"
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/263625/head:refs/nixpkgs-review/1
remote: Enumerating objects: 14, done.
remote: Counting objects: 100% (14/14), done.
remote: Compressing objects: 100% (9/9), done.
remote: Total 14 (delta 4), reused 8 (delta 4), pack-reused 0
Unpacking objects: 100% (14/14), 40.24 KiB | 508.00 KiB/s, done.
From https://github.com/NixOS/nixpkgs
   d77bda728d5..359d577687e  master     -> refs/nixpkgs-review/0
$ git worktree add /home/sgrb/.cache/nixpkgs-review/pr-263625-2/nixpkgs 359d577687ea3eb033590cf1259f0355e30b9c6f
Preparing worktree (detached HEAD 359d577687e)
Updating files: 100% (38165/38165), done.
HEAD is now at 359d577687e figlet: ignore implicit-function-declaration; fix build
$ git merge --no-commit --no-ff bad03d8cb8ff56e54503fe2a2128a04b1813df5a
Auto-merging pkgs/development/compilers/emscripten/default.nix
Automatic merge went well; stopped before committing as requested
$ nix build --nix-path nixpkgs=/home/sgrb/.cache/nixpkgs-review/pr-263625-2/nixpkgs nixpkgs-overlays=/var/tmp/tmp13nmdq72 --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed -f /home/sgrb/.cache/nixpkgs-review/pr-263625-2/build.nix
warning: Ignoring setting 'auto-allocate-uids' because experimental feature 'auto-allocate-uids' is not enabled
warning: Ignoring setting 'impure-env' because experimental feature 'configurable-impure-env' is not enabled

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/263625

1 package marked as broken and skipped:
magnetophonDSP.ConstantDetuneChorus

29 packages built:
emscripten faust faust2alqt faust2alsa faust2csound faust2firefox faust2jack faust2jackrust faust2jaqt faust2ladspa faust2lv2 faust2sc faustPhysicalModeling faustlive guitarix kapitonov-plugins-pack magnetophonDSP.CharacterCompressor magnetophonDSP.CompBus magnetophonDSP.LazyLimiter magnetophonDSP.MBdistortion magnetophonDSP.RhythmDelay magnetophonDSP.VoiceOfFaust magnetophonDSP.faustCompressors magnetophonDSP.pluginUtils magnetophonDSP.shelfMultiBand mooSpace open-music-kontrollers.mephisto tambura zrythm
```
