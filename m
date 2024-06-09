From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Laptop enters suspend even when in use
Date: Sun, 09 Jun 2024 22:58:54 +0000
Message-ID: <318397.c2156834210@nixpkgs.nixlore.dev>
In-Reply-To: <318397@nixpkgs.nixlore.dev>
References: <318397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318397#issuecomment-2156834210
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same started happening here as well a few days ago on unstable - displays turn off after 60 secs, even when watching a movie.
The only thing to prevent this is to wiggle the mouse or press keys on the keyboard.

There were no changes to any power management/screensaver settings here, neither in my NixOS configuration, nor interactively in my Plasma 6.0.5 session.

Still trying to figure out where this is coming from.

From my journal…
When the displays go black:
```
Jun 10 01:04:20 moria org_kde_powerdevil[2596]: org.kde.powerdevil: Unsatisfied policies, the action has been aborted
```
When I wiggle the mouse:
```
Jun 10 01:04:33 moria org_kde_powerdevil[2596]: org.kde.powerdevil: Unsatisfied policies, the action has been aborted
```

I don't really believe KDE Powerdevil is the culprit here (since also the KDE Plasma Screenlocker doesn't kick in, which is usually the case when the displays turn off), but just reacts to events by another component.
