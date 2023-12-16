From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Sat, 16 Dec 2023 13:38:39 +0000
Message-ID: <272380.c1858821015@nixpkgs.nixlore.dev>
In-Reply-To: <272380@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#issuecomment-1858821015
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> People generally already complain about Cargo.locks and package-lock.json being to big. Do we really need to make that problem worse?

I'd like to remind of #254798 (libwebp vulnerability) where a major pain-point was the heavy usage of FOD for dependency resolution making it fairly tricky to find out which packages are actually affected and now this can be derived from the build closure. A follow-up would be to implement a facility that allows applying patches to these dependencies, but that's out of scope IMHO.

Then, we'd be able to patch out the next log4j on our own for each Java/Kotline package built from source with this facility.

Another note from me: I always hate packaging new versions of signald because it always escalates extraordinary (just take a look at what got removed from `signald/default.nix` and you'll know what I mean ;-) )

Please note that I don't have the time right now to review the actual fetcher, this is mostly about the approach and how it affects packages I'm maintaining, specifically `signald`.

This gets a :+1: from me under the premise that we find a reasonable answer to

> I have a security-related question: what happens if a malicious contributor edits the "lockfile" so that it pulls in a malicious dependency?

that gets well-documented somewhere.
