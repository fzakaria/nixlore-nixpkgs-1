From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Tue, 13 May 2025 22:31:02 +0000
Message-ID: <406800.c2878105914@nixpkgs.nixlore.dev>
In-Reply-To: <406800@nixpkgs.nixlore.dev>
References: <406800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406800#issuecomment-2878105914
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Er... are. are you sure about that being an ancestor?

Yes.

> modified the first to make it work properly

Ah, crud, I had the arguments swapped on my side and failed to copy&paste the swapped order here.
Thanks for catching that, edited the comment.

> and the 2nd to ensure that I'm not going insane); d89fc19 is _not_ an ancestor of 6240366.

The command uses `grep -q`.
You'll have to check the return value (which is zero, otherwise my prompt would be red instead of green) or remove the `-q` which will print the commit (and then hang for a long time since it does not quit after the first occurrence).

> Plus... nix-diff shows that d89fc19e405cb2d55ce7cc114356846a0ee5e956 is using arrow v20 […]

Correct, this confirms that it is the older of the commits.
Arrow was upgraded to 20, caused a build failure in Ceph, and we downgraded it back to 19.
19 therefore is the more current commit, and 20 is the broken one (with even older commits going back to 19, but that was before the commit mentioned in the OP).

> Does nix only accept the last nixpkgs commit that was covered by hydra for specific packages instead of pulling directly from master? If so, I apologize for wasting your time.

There's documentation *somewhere* in [the contribution docs](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md) (sorry, don't have the capacity to find the specific section rn).

Basically:

- `master`: directly merged into, do not use yourself if you want any kind of binary cache
- `nixos-unstable`: this branch is updated after Hydra is done building all the packages for it (such that users get packages from the binary cache rather than having to build, say, the Linux kernel themselves because Hydra is still doing that)
- `nixos-xx.yy`: the branches which branch off twice a year (in a few days for example) and are maintained separately from *master* via backports and branch-specific contributions
- `release-xx.yy`: this is to *nixos-xx.yy* what *master* is to *nixos-unstable*; these branches are merged into, and when Hydra is done it in turn is merged into *nixos-xx.yy*

So if you're using the *nixos-unstable* channel, you will (*Note*: I edited this section twice because my brain is not doing what it should right now, sorry about that) have a broken Ceph as long as [any of the evaluations containing the broken build](https://hydra.nixos.org/build/296940639/evals) is the "latest finished one", unless you pin the channel to an earlier version.
Since the [last version to contain that build](https://hydra.nixos.org/eval/1815238) is (at time of writing) still building one can guess that [the one *following* that](https://hydra.nixos.org/eval/1815249) one is also still building.
Only when that last one is done, the change will be merged into the *nixos-unstable* branch and therefore will fix it "globally".
Until then it's either compiling Ceph yourself by using *master* (has been fixed for a few hours), since the [fixed Hydra build](https://hydra.nixos.org/build/297062161) is not done yet and therefore the binary cache does not contain a fixed package.
And as someone who regularly has to recompile Ceph because they need patches not contained in the latest release (Ceph release, not Nix related); you most probably do not want that, it takes ages and eats CPU cores for breakfast.
Users of the *nixos-xx.yy* channels are not affected as they did not get a breaking change to the arrow library merged into them.

Does this answer your question?
If not, feel free to ask for elaboration, although it may be good to do so via a Discourse post linking to this issue, which will automatically get a reference posted here, because we're straying off-topic a bit.
I don't mind either way, however the OP pinged a bunch of maintainers and I'm not sure whether or not they get subscribed automatically ^^
