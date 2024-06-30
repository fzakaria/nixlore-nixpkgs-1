From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wastebin: fix build on darwin
Date: Sun, 30 Jun 2024 12:41:01 +0000
Message-ID: <323545.c2198549833@nixpkgs.nixlore.dev>
In-Reply-To: <323545@nixpkgs.nixlore.dev>
References: <323545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323545#issuecomment-2198549833
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have not much experience on darwin, this is the error output:
```
[nix-shell:~/nixpkgs]$ nixpkgs-review pr 323545
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/323545/head:refs/nixpkgs-review/1
$ git worktree add /Users/pinpox/.cache/nixpkgs-review/pr-323545-1/nixpkgs 7e00526b3e30803309e621d24d54ec7d7b902a36
Preparing worktree (detached HEAD 7e00526b3e30)
Updating files: 100% (41913/41913), done.
HEAD is now at 7e00526b3e30 Merge pull request #323528 from r-ryantm/auto-update/emacsPackages.lsp-bridge
$ git merge --no-commit --no-ff 233d98f3ba66313fe8ffab1345ec519ada260b06
Automatic merge went well; stopped before committing as requested
$ nix build --file /nix/store/6gmdjp21pz16fd0ddyk13fa7bpwjlchy-nixpkgs-review-2.10.5/lib/python3.11/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/Users/pinpox/.cache/nixpkgs-review/pr-323545-1/nixpkgs nixpkgs-overlays=/tmp/tmpk648n39d' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --argstr system aarch64-darwin --argstr nixpkgs-path /Users/pinpox/.cache/nixpkgs-review/pr-323545-1/nixpkgs --argstr nixpkgs-config-path /tmp/tmptc1ldqqt.nix --argstr attrs-path /Users/pinpox/.cache/nixpkgs-review/pr-323545-1/attrs.nix
error: builder for '/nix/store/qqyzyf5n07slvv4v31mk91vcmmijjkry-wastebin-2.4.3.drv' failed with exit code 101;
       last 10 log lines:
       >     routes::tests::delete_via_link
       >     routes::tests::download
       >     routes::tests::insert_via_form
       >     routes::tests::insert_via_json
       >     routes::tests::insert_via_json_encrypted
       >     routes::tests::unknown_paste
       >
       > test result: FAILED. 7 passed; 8 failed; 0 ignored; 0 measured; 0 filtered out; finished in 2.01s
       >
       > error: test failed, to rerun pass `--bin wastebin`
       For full logs, run 'nix log /nix/store/qqyzyf5n07slvv4v31mk91vcmmijjkry-wastebin-2.4.3.drv'.
error: 1 dependencies of derivation '/nix/store/lgd11r546rfp6cda1n66cx7v2n5f4n7y-review-shell.drv' failed to build
```
