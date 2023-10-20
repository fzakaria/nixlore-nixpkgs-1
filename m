From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/stdenv: rewrite manual build procedure to be closer to an auto-build
Date: Fri, 20 Oct 2023 02:16:23 +0000
Message-ID: <262137.r1688980970@nixpkgs.nixlore.dev>
In-Reply-To: <262137@nixpkgs.nixlore.dev>
References: <262137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262137#pullrequestreview-1688980970
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@lf- thanks a lot, this is a clear improvement.

I have a stylistic change request: Please use plain text to explain commands instead of adding comments. It's significantly easier to read for people who are not fluent with the system yet (the distinction between regular "speech" and code seems to do things to our brains). It would be more work for you now, but since this is a central piece of documentation it will benefit countless beginners as time passes.

Please tell me if you don't have time to address the review comments, then I'll put it on my stack to take over once I get a couple of quiet minutes at the keyboard.

Concerning the maintenance state of `nix-shell` and `nix-develop` I have a possibly controversial opinion: development on both stalled, because there are too many tricky issues, and those all arise because Nix is trying to wrap a Nixpkgs feature. Hooking into stdenv builds should be done by stdenv facilities exclusively, and Nix should  only run a special executable that does this and is provided by the derivation in question. In other words, Nix should be fully oblivious to the existence of stdenv. Now this is not going to change anytime soon, because for that, Nix maintainers would have to let go of that feature, somewhat gracefully in fact, and someone would have to implement it in Nixpkgs.

What I'm trying to say: I'd prefer to stick to what works now and will surely work unchanged for a long time.
We can't count on any particular change to happen because it requires effort that may or may not be affordable at any given time - including fixing documentation of moving targets when it gets stale or irrelevant – but we can count on existing things to continue working, because that's kind of what Nix promises.

If you strongly disagree we can escalate this to the documentation team.
