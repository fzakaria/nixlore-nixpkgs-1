From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: Disable failing doCheck on aarch64-darwin
Date: Fri, 29 Nov 2024 18:29:35 +0000
Message-ID: <359214.c2508281377@nixpkgs.nixlore.dev>
In-Reply-To: <359214@nixpkgs.nixlore.dev>
References: <359214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359214#issuecomment-2508281377
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran a bisect and found a specific nixpkgs commit that introduced this bug in the --first-parent lineage of the 24.05 release branch:
```
23a55bf763106d8c15ddaf9cd60de023d41d7a2a is the first bad commit
commit 23a55bf763106d8c15ddaf9cd60de023d41d7a2a
Merge: ec96bdc34854 a4d32ff88947
Author: Vladimír Čunát <v@cunat.cz>
Date:   Sun Jun 23 11:24:23 2024 +0200

    Merge #319254: staging-next-24.05 iteration 1

    ...into release-24.05
```
Something in that merge introduces whatever it is that starts triggering this bug. Online resources talk about this behavior existing for >10y now so it's not some new apple feature. I'm very curious why this same bug doesn't rear its head in 24.11 or master, or in other software (I guess sbcl is the only one with a unit test that checks the calling env?)

Very interesting bug!

EDIT: if someone is interested in reproducing this , here's how you use git bisect:

1. find a known good commit
2. find a known bad commit (in this case it was origin/nixos-24.05)
3. find a command that you known triggers the bug , returning 0 if no bug, non-0 if bug (`nix-build --no-out-link --expr 'let p = import ./. {} ; in p.sbcl.overrideAttrs { checkPhase = "(cd tests ; ./run-tests.sh -- run-program.test.sh)"; }'`)
4. run:
    ```
    git bisect start --first-parent <bad> <good>
    git bisect run nix-build --no-out-link --expr 'let p = import ./. {} ; in p.sbcl.overrideAttrs { checkPhase = "(cd tests ; ./run-tests.sh -- run-program.test.sh)"; }'
    ```
nixpkgs uses a lot of merging so you want to start off with a --first-parent so it only tries commits that were actually in nixos-24.05, rather than intermediate commits from branches.
