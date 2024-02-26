From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] localai: init at 2.8.0
Date: Mon, 26 Feb 2024 13:03:06 +0000
Message-ID: <288269.c1964097828@nixpkgs.nixlore.dev>
In-Reply-To: <288269@nixpkgs.nixlore.dev>
References: <288269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288269#issuecomment-1964097828
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fyi, i'm having trouble getting this to build so far:

```
nix run nixpkgs#nixpkgs-review -- pr 288269
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/288269/head:refs/nixpkgs-review/1
$ git worktree add /home/kiara/.cache/nixpkgs-review/pr-288269-1/nixpkgs 8c826e35a91ac04504d1d061d258ad8b35050bed
Preparing worktree (detached HEAD 8c826e35a91a)
Updating files: 100% (39683/39683), done.
HEAD is now at 8c826e35a91a Merge pull request #263108 from b-rodrigues/quarto_1.4
$ git merge --no-commit --no-ff 8b0990fb586099893bbad221bd7a0d923debc52e
Automatic merge went well; stopped before committing as requested
$ nix build --nix-path nixpkgs=/home/kiara/.cache/nixpkgs-review/pr-288269-1/nixpkgs nixpkgs-overlays=/tmp/tmpxcs7_lpx --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed -f /home/kiara/.cache/nixpkgs-review/pr-288269-1/build.nix
error: builder for '/nix/store/xdyng4d09z6g03mrkd0xfwy2x9564vqn-localai-2.8.0.drv' failed with exit code 1;
       last 10 log lines:
       > go: downloading github.com/valyala/tcplisten v1.0.0
       > go: downloading github.com/matttproud/golang_protobuf_extensions v1.0.4
       > go: downloading github.com/xrash/smetrics v0.0.0-20201216005158-039620a65673
       > go: downloading github.com/cpuguy83/go-md2man/v2 v2.0.2
       > go: downloading github.com/russross/blackfriday/v2 v2.1.0
       > buildPhase completed in 9 minutes 1 seconds
       > Running phase: checkPhase
       > /nix/store/5j98bvxxb4wdmpgyn9nh13w7mp7jx2ga-stdenv-linux/setup: line 1582: getGoDirs: command not found
       > Running phase: installPhase
       > install: cannot stat 'localai': No such file or directory
       For full logs, run 'nix log /nix/store/xdyng4d09z6g03mrkd0xfwy2x9564vqn-localai-2.8.0.drv'.
error: 1 dependencies of derivation '/nix/store/35p9c9kcqhbmww3fnn6zahlycpd668l1-review-shell.drv' failed to build
```
