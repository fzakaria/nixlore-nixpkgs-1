From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_8: init at 8.1.1
Date: Wed, 19 Mar 2025 13:22:55 +0000
Message-ID: <362414.r2698253709@nixpkgs.nixlore.dev>
In-Reply-To: <362414@nixpkgs.nixlore.dev>
References: <362414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362414#pullrequestreview-2698253709
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I read through this PR as a committer who 

a. doesn't use Bazel
b. doesn't know Java that well
c. is just looking to unblock what looks like a stuck PR

So please bear that in mind.

I have a couple big pieces of feedback that would have made it much easier to say "merge immediately".

1. Splitting the mega-derivation into chunks, each of which was `callPackage`d from the main one. That makes it possible for me to say "yeah, that checks out" in chunks, rather than trying to keep the whole 600+ Nix derivation in my head as I'm reading it.
2. Use of patches throughout, so that all of the `sed` calls were reviewable through seeing them in context. Yes, this will be bigger in terms of bytes. Trying to figure out what a multi-line `sed` call is going to do is just super hard.
3. Use of the new Darwin SDK and interaction with recent developments there. More broadly, a lot of this derivation is dedicated to changing Bazel behavior on Darwin, and I found myself wondering whether it was overfitting on a stdenv that no longer is recommended.

There are lots of smaller things I commented on as a read through this PR, but those were the big ones.

I don't actually know if any of that is actually **blocking**, because as previously stated, I'm just here trying to unstick a PR without traction.
