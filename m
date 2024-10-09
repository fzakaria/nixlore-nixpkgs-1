From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Improve guidelines on commit separation
Date: Wed, 09 Oct 2024 20:12:22 +0000
Message-ID: <347586.c2403345221@nixpkgs.nixlore.dev>
In-Reply-To: <347586@nixpkgs.nixlore.dev>
References: <347586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347586#issuecomment-2403345221
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are some of my suggestions for guidelines (in no particular order):

- Moving a derivation around the filetree should be in a distinct commit with NO changes besides the move, and a change to `pkgs/top-level/all-packages.nix` when necessary.
	- Notable exceptions: NO-OP changes like `nixfmt` are fine.
- Using `nixfmt` should be commited separately from any actual changes, so as to ensure breaking changes are not compounded with simple formatting.
	- Notable exceptions: see aforementioned.
- Maintainer list additions should always come **before** commits using said maintainer attribute. I know this is already written somewhere but making it clearer would be good, because I often see this not followed.
	- Notable exceptions: None
- Commits should ideally target one file. An example can be updating a `passthru.updateScript` + refactoring a drv. The majority of the refactor is in a different commit, compliant with the old `passthru.updateScript`, and another commit updates the script and links it in the drv correctly.
	- Notable exeptions: Extremely minor changes like aforementioned "moving derivations", which usually requires changes to `pkgs/top-level/all-packages.nix` (or friends).

Original Comment
> This might've already been covered by your comment, but to be more direct:

> Moving a derivation to a diff folder (pkgs/by-name or anywhere else) should always be in a separate commit, with no other actions applied besides the move, except maybe changes that are noop's for evaluation, like running nixfmt.

> Formatting (nixfmt only) a derivation should ideally be accompanied by any in-derivation changes, if the PR has any. This is because should a revert be necessary, it wont require us to revert both the changes + the format commit.

> Maintainers list commits should always come before adding yourself as a maintainer to a package. I know this is already written somewhere but it should definitely be more clear, especially because I see many people do the reverse.

> Ideally each commit should target only one file, unless the only change done requires an accompanying change in another file. Say you are refactoring a drv and its update script. Ideally you should make one commit that changes only the drv itself, then another which changes the updatescript and includes whatever relevant linkage is required (in this scenario a multi file commit is okay because no other relevant changes are made). This would overall be good to prevent breakages in different files from requiring a full PR revert, and it helps guarantee that changes were compatible with the previous revision of this extra file so a revert wont break it.

> Apologies for the formatting, I'm haphazardly writing down my thoughts on a phone for what I think are good guidelines for PRs in general. I can totally revise this to be more clear later on, just wanted to share my thoughts.

> Regardless of whether my suggestion is acceptable or not, I agree that we need clearer guidelines. Ideally with accompanying examples as I find it's useful to see an example of what a certain guideline is trying to say, especially for a visual learner like me.
