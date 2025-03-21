From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mkdocs-awesome-nav: 2.10.1 -> 3.0.0
Date: Fri, 21 Mar 2025 12:19:41 +0000
Message-ID: <389086.rc2007471056@nixpkgs.nixlore.dev>
In-Reply-To: <389086.rc1995306200@nixpkgs.nixlore.dev>
References: <389086@nixpkgs.nixlore.dev> <389086.rc1995306200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389086#discussion_r2007471056
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-awesome-nav/default.nix b/pkgs/development/python-modules/mkdocs-awesome-nav/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    # depends on yet-unpackaged mkdocs-multirepo-plugin
> +    "tests/compatibility/test_multirepo.py"
> +    # depends on yet-unpackaged mkdocs-static-i18n plugin
> +    "tests/compatibility/test_static_i18n_folder.py"
> +    "tests/compatibility/test_static_i18n_suffix.py"
> +  ];
> +
> +  meta = with lib; {

Thank you, I do appreciate you taking the time to discuss this and bookmarked this thread for future reference :)

> Sorry, top-level is not the right term. What I meant is that with is discouraged except when it used in very local scenarios (with lib.maintainers; for instance).

Sorry, but citation needed. `with` is pretty local here, covering exactly 5 lines with 3 attributes where 2 of those 2 come from lib.

> This is true, and has been raised already: https://github.com/NixOS/nixpkgs/issues/387072.
> We definitely need to write those rules down at some point... (and ideally write a linter for most of them).

Thank you for the link, I hadn't noticed this iteration. Nevertheless we had this debate and various approaches to lessen debates like these before, so it's sadly not a given that this one will be more successful than its predecessors.

And even if it was: The correct time to enforce a style-guide IMO is *after* its written and merged, not before.

> I think that getting rid of lib; statements is a widespread stance among committers.

For top-level use and use covering most of a file: yes, I do agree with that and if you browse my commit history here you'll find that I removed a few of them.

For the use in meta covering 5 lines: no. Fun fact: It's cited as controversial in point 3 in the issue you linked - with contradicting advise depending on the committer: "Suggestions from different reviewers can contradict each other entirely. For example, https://github.com/NixOS/nixpkgs/pull/215733#discussion_r1103436510 requests that meta = { be changed to meta = with lib; {, while https://github.com/NixOS/nixpkgs/pull/385393#discussion_r1979266381 requests the opposite change."

> As it is not strictly written down, I will not do anything more than strongly encouraging you to go with the overall consensus. Maybe I missed a strong reason for keeping with in this particular case.

Gladly, if you provide some evidence or at least strong indicators that such consensus exists.
The reason for this discussion is not that I am married to that particular `with lib;` statement, but rather that such change suggestions are not helping (if they are not clearly and explicitly marked as optional).

They wont improve code quality, they will just lower contributions. I just wanted to update this package to the latest version, made sure it builds on two platforms and passes the test suite. And instead of shipping that to users we now spend time arguing about that `with` statement - which wasn't even introduced in this PR.


Or as the issue you linked puts: "The suggestions are frequently given to version bump PRs which do not touch the code that the suggestion applies to. Simon Tatham describes this as "The Ransom Note"" and "Suggestions are often low-value (in that they do not impact the resulting derivations produced) or easily automated"

> Some attempts are being worked on in draft PRs, but treewide PRs at the scale of nixpkgs are tricky and I think they are all stalled right now.

For meta attributes that is a comparatively simple change to automate. The recent formatting effort did involve much more complex changes for example. I am also fine with doing it piece-wise, but it should go into either a style guide and/or an RFC for that. Not be done via subjective reviews because then it just depends on how reviews it when - you'll note that this particular with statement was merged into master only few months ago ;)

have a nice day! Hope we'll get this merged eventually. :)
