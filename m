From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh-serve: wrapper for SSH ForceCommand
Date: Sun, 27 Sep 2026 10:32:23 +0000
Message-ID: <413627.r5329881606@nixpkgs.nixlore.dev>
In-Reply-To: <413627@nixpkgs.nixlore.dev>
References: <413627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413627#pullrequestreview-5329881606
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

(Picked a random open PR to review)

A few code-specific comments, plus there are several references to "implementations" in the code and commit message here, and it's not at all clear to me whether this is meant to refer to SSH implementations, Nix implementations, or something else. I'd like the wording could be changed to make that explicit.

I'd also like this to have an escape hatch, possibly by setting `allowed-commands = null` or similar, that restores the previous behaviour.  That means (a) if someone hits problems caused by this change, they can disable it easily, and (b) people using the bashless profile aren't forced to disable nix-ssh-serve.

I do think this warrants a release note, and IMO new NixOS tests would definitely be in scope for this PR.

The above is what I'd want to see before this could be merged, but I'm also not convinced this is the right fix in the first place. If there are versions of Nix that need to be able to run shell commands like `echo started` before they can launch `nix-store` or `nix-daemon`, that seems to me like a problem that should be fixed with those Nix implementations rather than by making the configuration here more complicated.

Possibly this indicates I'm misunderstanding the problem, but if that's the case, I think the problem needs to be better explained in the commit message and/or code comments.
