From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/startx: remove graphical-session assertions
Date: Sun, 30 Mar 2025 08:16:18 +0000
Message-ID: <394118.c2764444436@nixpkgs.nixlore.dev>
In-Reply-To: <394118@nixpkgs.nixlore.dev>
References: <394118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394118#issuecomment-2764444436
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, I do. Put these VTs to work.

Ok, that was not something I accounted for. Anyway, to my understanding those variables should be defined for the graphical session to work properly, regardless of what display manager you're using.

Is that a wayland session, maybe?

> If you wanted take away this use case, you might have started by adding a nixos assertion. This would have had the benefit of being discoverable without spending a full workday's worth of my time.

No, it's not possible to use a NixOS assertion. These assertions check whether the user imported some environment variables using `systemctl import-environment` from the xinitrc script: it must be done at runtime.

> How did the failure mode look, that you were trying to catch with this, when you tested it?

See for yourself, I've added a few automated tests: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/startx.nix#L112

> I.e. how would it look for a newbie to run into this assertion? What kind of bug reports did you expect us to get from somebody accidentally triggering this?

What happens when you don't set the environment correctly is that graphical-session.target fails with an assertion error, which you should see from `systemctl --user status` or `systemctl --user --failed`.
Consequently all graphical user services will hard fail; before this change any service would fail (or maybe not) in different ways depending on how they handle not being able to connect to X, dbus, etc.

> And most important: Do you think there might be a way to check for startx' requirements in a way that doesn't impact the main display manager?

I still think these assertions should not fail under any display manager, but apparently that's obviously incorrect. So, I'm not sure, I'll have to test what gnome is doing to start the session.

> Before going into a warm and fuzzy discussion of the relative merits of our respective expectations towards NixOS, can we first acknowledge one thing?

What do you want me to say? I'm of course sorry you lost a day worth of work, but I think I did everything as best as it can possibly be done: I've added documentation, automated tests and the PR was reviwed by a bunch of people. It's just hard to account for every possible setup given the large number of users of NixOS.
