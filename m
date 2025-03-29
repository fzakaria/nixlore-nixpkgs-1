From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/startx: remove graphical-session assertions
Date: Sat, 29 Mar 2025 23:49:29 +0000
Message-ID: <394118.c2764293860@nixpkgs.nixlore.dev>
In-Reply-To: <394118@nixpkgs.nixlore.dev>
References: <394118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394118#issuecomment-2764293860
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wait, what does startx have to do with gdm?

Nothing. That's exactly my point.

> Are you using two display managers at the same time?

Yes, I do. Put these VTs to work.

If you wanted take away this use case, you might have started by adding a nixos assertion. This would have had the benefit of being discoverable without spending a full workday's worth of my time.

> This expectation is quite unreasonable considering the amount of broken xinitrc scripts and related issues I have seen here.

Before going into a warm and fuzzy discussion of the relative merits of our respective expectations towards NixOS, can we first acknowledge one thing?

That is: What you were trying to do - presumably giving a gentle and easily discoverable notification of misconfiguration to newbies - had the hilariously opposed effect: Break valid configurations in such a way where it's almost impossible to tell what's wrong, even for veterans.

How did the failure mode look, that you were trying to catch with this, when you tested it? I.e. how would it look for a newbie to run into this assertion? What kind of bug reports did you expect us to get from somebody accidentally triggering this?

And most important: Do you think there might be a way to check for startx' requirements in a way that doesn't impact the main display manager?
