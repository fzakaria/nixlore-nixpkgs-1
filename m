From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: nightly-2025-01-25 -> nightly-2025-03-28
Date: Sat, 15 Mar 2025 01:00:15 +0000
Message-ID: <384323.c2726078481@nixpkgs.nixlore.dev>
In-Reply-To: <384323@nixpkgs.nixlore.dev>
References: <384323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384323#issuecomment-2726078481
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>The user interface to ruffle is backed by their rust UI abstraction over GTK3 and ALSA so I don't see the need specifically to see if it can load graphics modules because if that does happen it will be very obvious to anyone running the binary.

I know what you mean, but X11/XWayland support broke in the past on accident. The fact that they are using CPAL or GTK doesn't mean there can't be an issue, and with NixOS that counts doubly as there's a lot more room for things to break unexpectedly. (Even if they are working for other software in Nixpkgs.)

Obviously there's a limit because you don't want to test things that are just so obviously not going to break or not useful to report on if they do, but this is complex enough that we will not be able to anticipate the number of ways it might break. Having some end-to-end testing at a relatively cheap cost will just make it much more likely we'll find out before it gets merged.

>Playing an SWF file would be interesting though, admittedly I never looked into the format and don't know what would that entail (creating a swf file from scratch that plays audio).

It's not too hard, I typically use swftools. I did it for minimizing an issue for reporting to Lightspark in the past: https://github.com/lightspark/lightspark/issues/364

> 😞 that's not good, if it's an incomprehensible error like before we can try pushing this change in anyway and wait for a bug to be filed by other users so we can triage the issue.

The Darwin issue seems to be #385366 as FliegendeWurst said. I agree it isn't good. But as best as I can tell, it is *not* an issue with the Ruffle derivation, so I feel it shouldn't hold it up either.
