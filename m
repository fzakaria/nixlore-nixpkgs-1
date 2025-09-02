From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_8: init at 8.4.1
Date: Tue, 02 Sep 2025 17:07:02 +0000
Message-ID: <400941.r3177427690@nixpkgs.nixlore.dev>
In-Reply-To: <400941@nixpkgs.nixlore.dev>
References: <400941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400941#pullrequestreview-3177427690
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your work on this!

@boltzmannrain @hzeller Since the Bazel team appears to be inactive, how do you feel about adding yourselves to it (and considering dropping inactive maintainers from it)? The Bazel support in Nixpkgs could clearly use a lot of work and it would be good to have an active maintainer team for that. Being part of the team will also let you use the merge bot to merge PRs opened by @r-ryantm and by committers (though I imagine getting @r-ryantm to create automatic update PRs for this would require some `passthru.updateScript` engineering and some good fortune).

I realize that a committer to merge the changes is the bigger blocker here. I do not understand Bazel enough to feel qualified to give a truly thorough review of this, but the code does not scare me any more than the existing Bazel derivation, so I’m okay merging this once builds are verified. An update to the latest version would be great, but can come in a follow‐up PR. FWIW, it would be very nice to see this package become version‐generic rather than copy‐pasting, but it seems like the Bazel 8 build is different enough that a fresh start makes sense.

> Hmm, excluding darwin from platforms didn't help with CI wait time, check on darwin is still pending. Maybe because it was previously requested on this PR?

ofborg will still try to queue things up on Darwin even if they’re marked as unsupported, because it only finds out that the package is unsupported once the queue entry runs. Unfortunately ofborg hasn’t gotten as much attention as it needs lately and the Darwin runners in particular are very overloaded. I can help verify a Darwin build if you remove the exclusion commit. You can ping `@NixOS/darwin-maintainers` for that kind of thing in future, too.
