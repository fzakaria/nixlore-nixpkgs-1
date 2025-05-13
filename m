From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: enable frame pointers by default.
Date: Tue, 13 May 2025 07:24:49 +0000
Message-ID: <399014.c2875351067@nixpkgs.nixlore.dev>
In-Reply-To: <399014@nixpkgs.nixlore.dev>
References: <399014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399014#issuecomment-2875351067
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you give me an exact invocation I can try to reproduce? Using your exact one works for me:

```
[nix-shell:~/p/nixpkgs]$ nixpkgs-review pr 399014 --package stdenv --package util-linux --package hello
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs staging:refs/nixpkgs-review/0 pull/399014/merge:refs/nixpkgs-review/1
$ git worktree add /home/e/.cache/nixpkgs-review/pr-399014-1/nixpkgs d738b32e88c75a64cd38af177db3b4535d965b60
Preparing worktree (detached HEAD d738b32e88c7)
Updating files: 100% (47850/47850), done.
HEAD is now at d738b32e88c7 Merge 8eed8fb1a5041849aa84605604b106f2e79e6a32 into ada29458c993ad8cf8be3fb9c0afb776c29747b3

$ nix build --file /nix/store/v00cjfx58fk9kwgq7107vbg26mann5iv-nixpkgs-review-3.2.0/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/home/e/.cache/nixpkgs-review/pr-399014-1/nixpkgs nixpkgs-overlays=/tmp/nix-shell-2832-0/tmpjjqozoaw' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr local-system x86_64-linux --argstr nixpkgs-path /home/e/.cache/nixpkgs-review/pr-399014-1/nixpkgs --argstr nixpkgs-config-path /tmp/nix-shell-2832-0/tmpts8to0rw.nix --argstr attrs-path /home/e/.cache/nixpkgs-review/pr-399014-1/attrs.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/399014

--------- Report for 'x86_64-linux' ---------
11 packages built:
hello stdenv util-linux util-linux.bin util-linux.debug util-linux.dev util-linux.lib util-linux.login util-linux.man util-linux.mount util-linux.swap


$ /nix/store/1b068wbq8d6fpii8mv0kknhqmq556xp9-nix-2.28.3/bin/nix-shell --argstr local-system x86_64-linux --argstr nixpkgs-path /home/e/.cache/nixpkgs-review/pr-399014-1/nixpkgs --argstr nixpkgs-config-path /tmp/nix-shell-2832-0/tmpts8to0rw.nix --argstr attrs-path /home/e/.cache/nixpkgs-review/pr-399014-1/attrs.nix --nix-path 'nixpkgs=/home/e/.cache/nixpkgs-review/pr-399014-1/nixpkgs nixpkgs-overlays=/tmp/nix-shell-2832-0/tmpjjqozoaw' /nix/store/v00cjfx58fk9kwgq7107vbg26mann5iv-nixpkgs-review-3.2.0/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix
```
