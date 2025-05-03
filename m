From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/postgresql: move postStart into separate unit
Date: Sat, 03 May 2025 15:28:13 +0000
Message-ID: <403645.r2813247159@nixpkgs.nixlore.dev>
In-Reply-To: <403645@nixpkgs.nixlore.dev>
References: <403645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403645#pullrequestreview-2813247159
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a meh from me: I'm not a fan at all to make the module more complex for a broken feature. Not only because it's just poorly implemented convergence in a trenchcoat, also given the issues we've seen in the past (me and Ryan having to fix up numerous modules because the old implementation broke with Postgresql 15 right before the 23.11 release or this feature being outright broken after a glibc upgrade).

This change is in terms of complexity small enough to just do it, so I won't actively block it, however I also don't plan to fix any issues in the module associated with ensure*-style options, the -setup.service or support people encountering issues with that.

I should mention that I'm not only complaining, but as part of my Bachelor's thesis I do evaluate an approach on how to do state-management in a more principled way, i.e. without ad-hoc bash scripts wherever needed. I'll first need to get this thesis stuff done, but I'll hopefully get around to publish a proposal this Summer. So I'm kinda hopeful that we can talk about potential alternatives for this later this year ;)
