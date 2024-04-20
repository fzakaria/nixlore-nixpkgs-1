From: "9glenda" <9glenda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lc0: init at 0.30.0
Date: Sat, 20 Apr 2024 11:15:47 +0000
Message-ID: <305525.c2067642351@nixpkgs.nixlore.dev>
In-Reply-To: <305525@nixpkgs.nixlore.dev>
References: <305525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305525#issuecomment-2067642351
X-GitHub-Login: 9glenda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```sh
[nix-shell:~/projects/nixpkgs]$ nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
 remote: Enumerating objects: 622, done.
remote: Counting objects: 100% (397/397), done.
remote: Compressing objects: 100% (188/188), done.
remote: Total 300 (delta 220), reused 157 (delta 84), pack-reused 0
Receiving objects: 100% (300/300), 52.08 KiB | 720.00 KiB/s, done.
Resolving deltas: 100% (220/220), completed with 41 local objects.
From https://github.com/NixOS/nixpkgs
   8f9e7071ff1e..cd7e5cfd370a  master     -> refs/nixpkgs-review/0
$ git worktree add /home/glenda/.cache/nixpkgs-review/rev-bc6bd437e5937d199131e37f935dedb14923cef2-2/nixpkgs cd7e5cfd370a6105a095b77c3ed6ad1768233be8
Preparing worktree (detached HEAD cd7e5cfd370a)                                                                                                                                           UUpdating files: 100% (41045/41045), done.
HEAD is now at cd7e5cfd370a Merge pull request #305431 from r-ryantm/auto-update/babashka-unwrapped
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/glenda/.cache/nixpkgs-review/rev-bc6bd437e5937d199131e37f935dedb14923cef2-2/nixpkgs nixpkgs-overlays=/run/user/1000/tmp2vsb0sdg -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git merge --no-commit --no-ff bc6bd437e5937d199131e37f935dedb14923cef2
Automatic merge went well; stopped before committing as requested
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/glenda/.cache/nixpkgs-review/rev-bc6bd437e5937d199131e37f935dedb14923cef2-2/nixpkgs nixpkgs-overlays=/run/user/1000/tmp2vsb0sdg -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
1 package added:
lc0 (init at 0.30.0)

$ nix build --file /nix/store/9cn2p86xbz0na1qrvjcra3zv5hfcxjcm-nixpkgs-review-2.10.4/lib/python3.11/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path nixpkgs=/home/glenda/.cache/nixpkgs-review/rev-bc6bd437e5937d199131e37f935dedb14923cef2-2/nixpkgs nixpkgs-overlays=/run/user/1000/tmp2vsb0sdg --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr system x86_64-linux --argstr nixpkgs-path /home/glenda/.cache/nixpkgs-review/rev-bc6bd437e5937d199131e37f935dedb14923cef2-2/nixpkgs --argstr nixpkgs-config-path /run/user/1000/tmptmb31h66.nix --argstr attrs-path /home/glenda/.cache/nixpkgs-review/rev-bc6bd437e5937d199131e37f935dedb14923cef2-2/attrs.nix
1 package built:
lc0

$ /nix/store/03a4f9rij2z4mmwprlbip3mrnnfaw0yd-nix-2.18.2/bin/nix-shell --argstr system x86_64-linux --argstr nixpkgs-path /home/glenda/.cache/nixpkgs-review/rev-bc6bd437e5937d199131e37f935dedb14923cef2-2/nixpkgs --argstr nixpkgs-config-path /run/user/1000/tmptmb31h66.nix --argstr attrs-path /home/glenda/.cache/nixpkgs-review/rev-bc6bd437e5937d199131e37f935dedb14923cef2-2/attrs.nix --nix-path nixpkgs=/home/glenda/.cache/nixpkgs-review/rev-bc6bd437e5937d199131e37f935dedb14923cef2-2/nixpkgs nixpkgs-overlays=/run/user/1000/tmp2vsb0sdg /nix/store/9cn2p86xbz0na1qrvjcra3zv5hfcxjcm-nixpkgs-review-2.10.4/lib/python3.11/site-packages/nixpkgs_review/nix/review-shell.nix
```
