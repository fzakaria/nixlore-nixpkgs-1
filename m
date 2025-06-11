From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Team request - NixOS/browser-maintainers
Date: Wed, 11 Jun 2025 15:18:25 +0000
Message-ID: <415695.c2963239446@nixpkgs.nixlore.dev>
In-Reply-To: <415695@nixpkgs.nixlore.dev>
References: <415695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415695#issuecomment-2963239446
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Aren't most of the updates just changes in URLs and hashes? Can we automate them out of the way to allow maintainers focusing on breaking changes?

Yes, there is a bot to automate updates (@r-ryantm). The thing is, it runs the update script once a week or so, and that interval is not enough for security critical packages. 

A part of this proposal to address that issue as well, to increase the interval of update script run for security critical packages. 

> It’d be nice to have automatic updates reliable enough and with loud enough failures to work for even security‐sensitive packages, but just making a timer a bit faster isn’t going to achieve that. Relying on the merge bot also won’t work when a package needs adapting to work for a security update.

Indeed, merge bot as of now can only merge PRs that from r-ryantm. If PR is manually made by a human (ie, backporting an upstream fix), it would fail. Fixing this, is also the intention of this proposal, since maintainers can't just ping `NixOS/nixpkgs-commiter` team to ask for a merge. Maintainers can ping this team. 

And I agree r-ryantm is probably overloaded and not suited for automation of security critical packages. Would be nice to have an alternative.... 

(Last resort I can think of is a GitHub action that runs the update script and creates PRs)
