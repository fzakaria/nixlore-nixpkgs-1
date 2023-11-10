From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/postgresql: deprecate ensurePermissions, fix ensureUsers for postgresql15
Date: Fri, 10 Nov 2023 19:10:40 +0000
Message-ID: <266270.c1806294172@nixpkgs.nixlore.dev>
In-Reply-To: <266270@nixpkgs.nixlore.dev>
References: <266270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266270#issuecomment-1806294172
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > You don't need to migrate existing systems, just remove ensureUsers and ensurePermissions. The removal of those options is ignored (part of why they're broken in the first place).
> 
> I kind of disagree, if possible we should make it so people are able to actually migrate their current configuration to one that has the same semantics.

Also, the right way to do this in such situation is to provide the equivalent snippet of code to do it, people who are expert enough with PostgreSQL very much knows how to use initialScript to perform the equivalent of an `ensurePermissions`, leaving users who doesn't know how to use PostgreSQL vulnerable.

We don't have silver bullets for those users, normally, the community would have worked towards solution in time to avoid this scenario.

From a release management perspective, what I see is the following:

- Users who knows PostgreSQL are fine albeit maybe a bit annoyed they have to do manual things now
- Users who doesn't know PostgreSQL either:
   - are installing a new machine and pick up a tutorial mentioning those directives → they don't exist anymore, they are confused and ragequit/are not happy about NixOS
   - are upgrading to this new version of NixOS → they don't exist anymore but we tell them to just remove the directives and it will work because they already installed the database and we warn them of migrating if they rely on those expressions.

Can we make this better in time for the branch-off?

From my POV, documentation, release notes and snippets to migrate away simple cases can be provided, but I don't believe we should offer an automatic solution because we cannot apply engineering practices to stabilize it in time for the branch-off, it is too late.

So I am in favor of:

- using mkRemovedOption on it, pointing at some documentation explaining how to migrate
- write a blurb in unstable
- write a blurb in release notes for 23.11
- write documentation in the manual on how to perform permission bestowing using initialScript
- offer to anyone who is unhappy about that to do better for 24.05 and re-introduce it

Keeping it as a deprecated option does not seem useful to me because it is broken at the moment and no one offered a fix for it. Keeping a broken deprecated option seems weird to me, you can just remove it and fix it this way. Also, it forces people to take ownership of their convergence logic for their databases via `initialScript`.

In an ideal world, someone would have written tool I asked for multiple years that is to offer automatic ways to migrate deprecation / removals by new snippets, but it doesn't exist so users will have to do it manually, that's unfortunate but I hope I won't do it by myself someday :P.
