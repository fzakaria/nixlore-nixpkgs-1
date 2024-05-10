From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brickstore: init at 0-unstable-2024-05-02
Date: Fri, 10 May 2024 13:43:20 +0000
Message-ID: <309937.c2104636101@nixpkgs.nixlore.dev>
In-Reply-To: <309937@nixpkgs.nixlore.dev>
References: <309937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309937#issuecomment-2104636101
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somebody with commit access has to merge it, so there are a couple of scenarios:

- You just wait until someone with commit access finds this PR and decides to merge it.
- You can post the PR on https://discourse.nixos.org/t/prs-already-reviewed/2617 and again wait for some with commit access to merge it.

For future PR's that haven't been reviewed yet, you can ask on https://discourse.nixos.org/t/prs-ready-for-review/3032 or if you have Matrix account you can ask here too: https://app.element.io/#/room/#review-requests:nixos.org [^1]

I added a backport label, which will automatically create a backport PR that will "back port" the program to nixpkgs unstable. You can track the progress here: https://nixpk.gs/pr-tracker.html?pr=309937

When it gets merged into `master`, you can skip waiting for the backport to be merged, by temporarily installing the package with `nix profile install github:NixOS/nixpkgs/master#brickstore`[^2] and after it arrives in the channel (or inputs if you use flakes), you can remove it from the profile.

And final note to save time and effort for both yourself and reviewers, please ***take a careful look again*** at [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions) so there is less back and forth, and future PR can get merged faster!

### Wishing you luck for any future PRs!

[^1]: If it takes too long for it to be merged, you can also post in the review requests channels as well.
[^2]: You will need to have the new `nix3` commands enabled for this, though:
https://nixos.org/manual/nix/stable/contributing/experimental-features.html?highlight=experimental-features
https://nixos.org/manual/nix/stable/command-ref/new-cli/nix3-profile
