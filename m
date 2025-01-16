From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cursor -> add platforms
Date: Thu, 16 Jan 2025 03:00:37 +0000
Message-ID: <373494.c2594371829@nixpkgs.nixlore.dev>
In-Reply-To: <373494@nixpkgs.nixlore.dev>
References: <373494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373494#issuecomment-2594371829
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I need you to merge the two commits:
1. Make your change I suggested and commit it. Now you have three commits.
2. `git rebase -i HEAD~3` to rebase the last three commits
3. Change the first two commits from `pick` to `squash`, then save and exit the text editor
4. You'll be asked to edit the commit message. I recommend `code-cursor: add darwin support {x86,aarch64}

Then `git push --force-with-lease`

After that, it's time to update the long commit message at the top of this page:
1. Uncheck all platforms, then only check the ones you have built and run the app on from this PR. (Build: `NIXPKGS_ALLOW_UNFREE=1 nix-build -A code-cursor`. The last line will look like this: `/nix/store/zrgx0yk46gyg13mfvybizkx5z002gli1-cursor-0.44.11` and you will add `/bin/cursor` to it like so: `/nix/store/zrgx0yk46gyg13mfvybizkx5z002gli1-cursor-0.44.11/bin/cursor`. That should launch the app.
2. Check "Tested, if applicable" at the top of this screen
3. Run `nix-shell -p nixpkgs-review --run "NIXPKGS_ALLOW_UNFREE=1 nixpkgs-review pr 373494 --post-result"` to build this package, anything that depends on it (nothing), and post the results of that compilation to this thread.
4. Now check "Tested compilation of all packages..." at the top of this page.
5. If you built and ran the app in step 1, check "Tested basic functionality of all binary files" at the top of this page.
6. Skip the release notes entry.
7. Check "Fits CONTRIBUTING.md" at the top of the page. (I've walked you through all the appropriate steps).
8. Now edit the message at the top of the page to begin with:
```sh
Added Darwin x86/aarch664 to sources
Added corresponding build and install functions
Added Darwin downloads to update script
Added self to maintainers
```
and remember to save it. (There will be a save button below the long text box).

Finally, click the circular arrows next to my username under Reviewers. That re-requests a review.

While you're doing that, I'll test the update script.
