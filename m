From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: nightly-2025-01-25 -> nightly-2025-03-28
Date: Mon, 10 Mar 2025 04:25:39 +0000
Message-ID: <384323.c2709399653@nixpkgs.nixlore.dev>
In-Reply-To: <384323@nixpkgs.nixlore.dev>
References: <384323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384323#issuecomment-2709399653
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jchv


Thanks for dropping in and reviewing. If the darwin issue seems to be on a per-machine basis then I'll accept that for now. Though considering nothing has really changed in terms of darwin deps besides the source update that it probably isn't a blocker. The big refactoring was on the Linux side. 

Otherwise, can you confirm that this is a ruffle specific issue or not or that this is reproducible in other packages? 

> Re-introducing with seems like a mistake.

I realize now that the tradeoffs aren't worth it. I reverted that change. 

> Are you absolutely sure all of those dependencies are not needed?

Ruffle's windowing system uses `gtk3` which itself has both a wayland and x11 backend so the separate dependencies for xorg and cairo are redundant. A lot of the other dependencies are baggage from older versions of ruffle that required them but don't anymore but were just never removed. 

The ruffle Git repo also lists out dependencies for linux so I based it off of that and my own testing (GNOME 47 with both x11 and wayland). 

> I don't know if repo = finalAttrs.pname makes sense. 

It doesn't. Thanks for pointing that out, I got too overzealous with refactoring and made the code harder to interface with. I have also reverted this change. 

My goal with this review was to focus on making the derivation simpler while also meeting half way on issues like building the extra programs besides the desktop client because a lot of ruffle ports to different operating systems only include the player and very rarely have a more convenient option to build everything else. 

Also a new issue is introduced because openh264 2.5.0 and under have a remote network [vulnerability](https://github.com/cisco/openh264/security/advisories/GHSA-m99q-5j7x-7m9x).  Work still has to be done upstream to update openh264 up to 2.6.x+.

I really wish ruffle didn't have the annoying on by-default behavior of downloading the `.so` file from cisco directly so overriding is still our move here anyway.
