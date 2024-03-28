From: "milas" <milas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unit: 1.32.0 -> 1.32.1
Date: Thu, 28 Mar 2024 04:10:14 +0000
Message-ID: <299649.c2024360718@nixpkgs.nixlore.dev>
In-Reply-To: <299649@nixpkgs.nixlore.dev>
References: <299649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299649#issuecomment-2024360718
X-GitHub-Login: milas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review output:

Details
```
❯ nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"
these 2 paths will be fetched (0.11 MiB download, 0.62 MiB unpacked):
/nix/store/kmff8kqibvlyia3yz4lg526pb224675w-nixpkgs-review-2.10.3
/nix/store/4jbfmbassbala941y4920zkjfmzq69gn-python3.11-argcomplete-3.2.2
copying path '/nix/store/4jbfmbassbala941y4920zkjfmzq69gn-python3.11-argcomplete-3.2.2' from 'https://cache.nixos.org'...
copying path '/nix/store/kmff8kqibvlyia3yz4lg526pb224675w-nixpkgs-review-2.10.3' from 'https://cache.nixos.org'...
no oauth token found for github.com
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
remote: Enumerating objects: 35, done.
remote: Counting objects: 100% (35/35), done.
remote: Compressing objects: 100% (23/23), done.
remote: Total 35 (delta 15), reused 23 (delta 10), pack-reused 0
Unpacking objects: 100% (35/35), 50.59 KiB | 7.23 MiB/s, done.
From ssh://github.com/NixOS/nixpkgs
* [new branch]                master     -> refs/nixpkgs-review/0
$ git worktree add /home/milas/.cache/nixpkgs-review/rev-a9a8aba3826071401196744521f3e2cbda241762/nixpkgs 4c731c3c34b5e79c68c6210c827097cb284b80ab
Preparing worktree (detached HEAD 4c731c3c34b5)
Updating files: 100% (40535/40535), done.
HEAD is now at 4c731c3c34b5 Merge pull request #299571 from r-ryantm/auto-update/boxbuddy
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/milas/.cache/nixpkgs-review/rev-a9a8aba3826071401196744521f3e2cbda241762/nixpkgs nixpkgs-overlays=/run/user/1000/tmp4177aa7g -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git merge --no-commit --no-ff a9a8aba3826071401196744521f3e2cbda241762
Automatic merge went well; stopped before committing as requested
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/milas/.cache/nixpkgs-review/rev-a9a8aba3826071401196744521f3e2cbda241762/nixpkgs nixpkgs-overlays=/run/user/1000/tmp4177aa7g -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
1 package updated:
unit (1.32.0 → 1.32.1)

$ nix build --nix-path nixpkgs=/home/milas/.cache/nixpkgs-review/rev-a9a8aba3826071401196744521f3e2cbda241762/nixpkgs nixpkgs-overlays=/run/user/1000/tmp4177aa7g --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed -f /home/milas/.cache/nixpkgs-review/rev-a9a8aba3826071401196744521f3e2cbda241762/build.nix
1 package built:
unit

$ /nix/store/cydbsmqkxk30didm1rlz8ffk5wfa9gva-nix-2.18.2/bin/nix-shell /home/milas/.cache/nixpkgs-review/rev-a9a8aba3826071401196744521f3e2cbda241762/shell.nix --nix-path nixpkgs=/home/milas/.cache/nixpkgs-review/rev-a9a8aba3826071401196744521f3e2cbda241762/nixpkgs nixpkgs-overlays=/run/user/1000/tmp4177aa7g
```
