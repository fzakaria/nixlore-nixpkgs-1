From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Sun, 25 May 2025 16:12:30 +0000
Message-ID: <385143.c2907920225@nixpkgs.nixlore.dev>
In-Reply-To: <385143@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#issuecomment-2907920225
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ElvishJerricco I'm not sure I understand why you're reacting so strongly. I guess you're annoyed at the stage this reached, but even if you saw this just now, it's been open for now 4 months and I literally pinged on at least 5 different days the nixos matrix channel. I'm not sure what I could have done more to help you notice it. To be honest I could have reasonably landed this like a month ago, when there were no strong objections against it and it had already been opened for 3 months. This would not have been a misuse of the commit bit.

I dismissed your review because I addressed all the points I could address, and I even requested another review from you. This has absolutely no relationship with commit power — if I had landed despite ongoing strong substantiated objections it would definitely have been, but I did not. I don't even think someone needs the commit bit to dismiss a review on their PR? I'm pretty sure I did that in the past on repositories I don't have commit rights to.

-----

@K900 I can't see any more minimal surface to implement this. The only alternative I can think of would be to only expose an `autoDesync` flag on containers, without exposing the desync infrastructure. But I'm relatively sure people would want to be able to desync outside of containers anyway, even if it goes beyond of the "stability guarantees of nixpkgs" that AFAICT are not actually guaranteed. And such a change would not actually lessen implementation complexity, just reduce the API surface — we still need the full implementation in order to get the benefits.

I hope my tone is not too bad in my answer, the recent exchanges have gotten me in a negative state of mind and I couldn't find any better words… and I can't answer other messages without answering yours too. Please forgive me if I'm sounding dismissive of your idea. This being said, I'm open to any idea you could have that'd allow to get the same behavior with less engineering on the nixpkgs side!
