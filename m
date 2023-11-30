From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Ensure all jobset attributes evaluate, and check that in CT
Date: Thu, 30 Nov 2023 05:46:51 +0000
Message-ID: <269356.c1833146079@nixpkgs.nixlore.dev>
In-Reply-To: <269356@nixpkgs.nixlore.dev>
References: <269356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269356#issuecomment-1833146079
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, the latest push squashes and does major cleanup to the version history.

I believe it addresses all of the issues raised, except for the one listed below.  @infinisil @piegamesde would you mind taking one more look at this?

---

The only unresolved issue is the question of whether to:

1. Block this PR on waiting for changes to ofborg or
2. Temporarily place the `release-attrpaths-superset.nix` test in a suboptimal location (`lib/tests`) until ofborg gets around to adding a non-`lib` test entry point (maybe `pkgs/test/release/default.nix`).  As soon as ofborg does that, we can move the test to its final resting location.

I think we should go with (2), but not simply because this is my PR.

In general, forcing certain changes to jump through more artificial hoops than other changes is a dangerous path to head down.  Nixpkgs is in some ways like wikipedia -- anybody can edit anything, subject only to the review process, CI, and a committer merging it.  On an emotional level nobody really likes other people editing what they've written, but we all have to put that aside in order to produce this amazing, reality-altering software together.

:warning: **If we allow there to exist mechanisms (like ofborg being randomly in another repo with a smaller and less-responsive committer group) by which people can make it *artificially* more difficult to change certain pieces of code, there will be a creeping temptation for people to apply those mechanisms[^1] to their own changes.  In effect, a way of making their own work "more permanent" than other peoples'.  This is really bad for nixpkgs in the long run, and we should resist it on principle.  It's ossification, slow death -- we'll end up like Debian, and not in the good ways.** :warning:

I think it's bonkers that ofborg isn't in the monorepo, but I accept that that isn't going to change anytime soon.  Until it does change, I feel very strongly that ofborg's separate-repo-ness must never be an additional impediment, no matter how small, to any change that can be implemented without modifying ofborg (like this PR).  Otherwise people will exploit that and be incentivized to entwine their work with ofborg as a way of making their work "more permanent" than everybody else's.

[^1]: I have already seen examples of this with mass-rebuilds and `staging`.  I have noticed more than a few instances of people resisting coding styles which would make it easier to change certain codepaths without causing a mass-rebuild, since having to go through staging is one of those artificial/unintentional friction sources.
