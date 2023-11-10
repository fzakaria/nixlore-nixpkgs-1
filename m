From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/postgresql: deprecate ensurePermissions, fix ensureUsers for postgresql15
Date: Fri, 10 Nov 2023 19:46:56 +0000
Message-ID: <266270.c1806340908@nixpkgs.nixlore.dev>
In-Reply-To: <266270@nixpkgs.nixlore.dev>
References: <266270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266270#issuecomment-1806340908
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, in practice, anyone saying this should probably look into fixing properly ensure options but I didn't find a lot of folks wanting to work on that yet and most people tend to do very partial proposals, see https://github.com/NixOS/nixpkgs/issues/206467, https://github.com/NixOS/rfcs/pull/155.

Sorry, I didn't mean to imply that the _proper_ fix is easy. I agree with you that there is a lot of work to be done in this area if we want a full-featured system.

> Short term is that people didn't maintain ensure options enough and we are in the situation where they are too broken for us to offer sane guarantees and reinvent them on a short notice.

I don't think we need to re-invent them, approaches like this MR are good enough IMO to tide us over with the v15 update.

> pushing the risk on "well you were supposed to have backups" doesn't seem an acceptable tradeoff IMHO.

:+1: 

> The goal here is to drop sufficient options to have a workable ecosystem

:+1:

> if you believe you can re-introduce ensurePermissions with enough testing and proper stuff, please send such a PR, but be mindful of the engineering we need to test it properly.

That's not what I meant to imply, sorry if that's how I came across. I totally respect the fact that this is a hard problem and needs more engineering for a proper solution.

I simply wanted to high-light a part of the analysis in this MR which led to a design that was more restrictive than seemed necessary IMO, when making it more open does not add much complexity to the module.

If this were to be merged in as-is, I think it would indeed be good enough for 99% of cases.

I also agree with your analysis for the upcoming release, I think this is probably the best we can do in that timeframe.

Once again, I apologize if I appeared dismissive, that was not my intention in commenting on this MR. Thank you everybody for trying to solve the issue.
