From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gramps: 5.1.6 -> 5.2.0, drop legacy builder
Date: Wed, 20 Mar 2024 08:33:18 +0000
Message-ID: <291646.c2009028512@nixpkgs.nixlore.dev>
In-Reply-To: <291646@nixpkgs.nixlore.dev>
References: <291646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291646#issuecomment-2009028512
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review fails to evaluate for me:

```
│❯ nixpkgs-review pr 291646                                                                                                                                                                                                                           │
│$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/291646/head:refs/nixpkgs-review/1                                                                                              │
│$ git worktree add /home/pinpox/.cache/nixpkgs-review/pr-291646-1/nixpkgs 8687ddab9f7479679b899aa27b63be6334650796                                                                                                                                   │
│Preparing worktree (detached HEAD 8687ddab9f74)                                                                                                                                                                                                      │
│Updating files: 100% (40536/40536), done.                                                                                                                                                                                                            │
│HEAD is now at 8687ddab9f74 Merge pull request #297404 from r-ryantm/auto-update/werf                                                                                                                                                                │
│$ git merge --no-commit --no-ff 4ace37ff4e6b841de9baf28318b39a5d0461267d                                                                                                                                                                             │
│Auto-merging pkgs/applications/misc/gramps/default.nix                                                                                                                                                                                               │
│Automatic merge went well; stopped before committing as requested                                                                                                                                                                                    │
│error:                                                                                                                                                                                                                                               │
│       … while calling the 'listToAttrs' builtin                                                                                                                                                                                                     │
│                                                                                                                                                                                                                                                     │
│         at /nix/store/i47y1c2dcsr877irqrc81qgrlcmhzgip-nixpkgs-review-2.10.3/lib/python3.11/site-packages/nixpkgs_review/nix/evalAttrs.nix:46:1:                                                                                                    │
│                                                                                                                                                                                                                                                     │
│           45|                                                                                                                                                                                                                                       │
│           46| listToAttrs (concatMap getProperties attrs)                                                                                                                                                                                           │
│             | ^                                                                                                                                                                                                                                     │
│           47|                                                                                                                                                                                                                                       │
│                                                                                                                                                                                                                                                     │
│       … while calling the 'concatMap' builtin                                                                                                                                                                                                       │
│                                                                                                                                                                                                                                                     │
│         at /nix/store/i47y1c2dcsr877irqrc81qgrlcmhzgip-nixpkgs-review-2.10.3/lib/python3.11/site-packages/nixpkgs_review/nix/evalAttrs.nix:46:14:                                                                                                   │
│                                                                                                                                                                                                                                                     │
│           45|                                                                                                                                                                                                                                       │
│           46| listToAttrs (concatMap getProperties attrs)                                                                                                                                                                                           │
│             |              ^                                                                                                                                                                                                                        │
│           47|                                                                                                                                                                                                                                       │
│                                                                                                                                                                                                                                                     │
│       (stack trace truncated; use '--show-trace' to show the full trace)                                                                                                                                                                            │
│                                                                                                                                                                                                                                                     │
│       error: attribute 'mainProgram' already defined at /home/pinpox/.cache/nixpkgs-review/pr-291646-1/nixpkgs/pkgs/applications/misc/gramps/default.nix:92:5                                                                                       │
│                                                                                                                                                                                                                                                     │
│       at /home/pinpox/.cache/nixpkgs-review/pr-291646-1/nixpkgs/pkgs/applications/misc/gramps/default.nix:94:5:                                                                                                                                     │
│                                                                                                                                                                                                                                                     │
│           93|     homepage = "https://gramps-project.org";                                                                                                                                                                                          │
│           94|     mainProgram = "gramps";                                                                                                                                                                                                           │
│             |     ^                                                                                                                                                                                                                                 │
│           95|     maintainers = with maintainers; [ jk pinpox tomasajt ];                                                                                                                                                                           │
│https://github.com/NixOS/nixpkgs/pull/291646 failed to build: nix --extra-experimental-features nix-command no-url-literals --system x86_64-linux eval --nix-path nixpkgs=/home/pinpox/.cache/nixpkgs-review/pr-291646-1/nixpkgs nixpkgs-overlays=/tm│
│p/tmp2ll7_bxa --json --impure --no-allow-import-from-derivation --expr (import /nix/store/i47y1c2dcsr877irqrc81qgrlcmhzgip-nixpkgs-review-2.10.3/lib/python3.11/site-packages/nixpkgs_review/nix/evalAttrs.nix { attr-json = /tmp/tmpyz6yu3kl; }) fai│
│led to run, /tmp/tmpyz6yu3kl was stored inspection                                                                                                                                                                                                   │
│$ git worktree remove -f /home/pinpox/.cache/nixpkgs-review/pr-291646-1/nixpkgs 
```
