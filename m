From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/startx: remove graphical-session assertions
Date: Mon, 31 Mar 2025 06:30:29 +0000
Message-ID: <394118.c2765260620@nixpkgs.nixlore.dev>
In-Reply-To: <394118@nixpkgs.nixlore.dev>
References: <394118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394118#issuecomment-2765260620
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is that a wayland session, maybe?

Nope, `services.xserver.displayManager.gdm.wayland = false;`

Gnome is weird and ever changing. Maybe those variables are set in gnome-shell?

>> How did the failure mode look, that you were trying to catch with this, when you tested it?
>
> See for yourself, I've added a few automated tests: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/startx.nix#L112

Yeah, I was looking at these, but I'm not seeing anything testing the failure mode. Also, I don't think that this PR - removing the assertion - breaks any of your tests, so I'm not sure what's there for me to see?

> What happens when you don't set the environment correctly is that graphical-session.target fails with an assertion error, which you should see from `systemctl --user status` or `systemctl --user --failed`. Consequently all graphical user services will hard fail; before this change any service would fail (or maybe not) in different ways depending on how they handle not being able to connect to X, dbus, etc.

Yeah, OK. Maybe when going into a misconfigured startx session this approach gives clear results - hence why I asked about the failure mode / newbie experience you're expecting.

As I said, for the gnome session, it does not: For that, the log is full of irrelevant errors anyway, but then the failed assertion shows as just a warning.

> What do you want me to say? I'm of course sorry you lost a day worth of work, 

I don't want to get you to say anything in particular, your words are yours to use. Appreciate the apology though.

What I would *like* you to *do*, is to either merge this PR as is or come with a better proposal. Possibly both.
