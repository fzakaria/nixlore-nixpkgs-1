From: "nipsy" <nipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: Game "Lost But Found" has no audio
Date: Thu, 27 Feb 2025 20:56:25 +0000
Message-ID: <371413.c2689093842@nixpkgs.nixlore.dev>
In-Reply-To: <371413@nixpkgs.nixlore.dev>
References: <371413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371413#issuecomment-2689093842
X-GitHub-Login: nipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll reply to my own issue here in case it's the same problem for the original report or, at the very least, in case it helps someone else in a similar situation.

I happened to notice by chance at one point when trying to start up "No Man's Sky" that my pwvucontrol very briefly showed an output when I happened to flip over to that desktop (using i3 with the mixer on its own virtual desktop) but quickly disappeared.  This gave me the insight that perhaps this particular game is disabling audio entirely when losing focus.

And sure enough, after running `pw-link -om` in a remotely connected terminal, I could see the audio outputs being created and destroyed anytime the game would gain and subsequently lose focus, respectively.

After identifying the correct output with `wpctl status` I was able to `wpctl set-volume 225 100` and sure enough, the game has working audio again, at least whenever it has focus.

I've noticed that some number of my applications actually start with their sound fully muted.  I'm not sure if this is some default in wireplumber or pipewire itself, but it seems like a bad default none the less.  After fixing them once, I think they tend to stay on afterward.  Ideally, applications themselves would have the option (as a lot of games do) to keep playing sound even in the background.  NMS doesn't unfortunately, leading to this rather unfortunate situation.

Anyway, that "fixes" my situation at least.  Hopefully this will help someone else seeing a similar problem.
